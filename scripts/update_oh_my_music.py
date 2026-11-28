#!/usr/bin/env python3
import hashlib
import os
import re
import urllib.parse
import urllib.request


PRODUCT_URL = "https://tntlabs.kr/shop/oh-my-music"
DOWNLOAD_PATTERN = re.compile(
    r'href="(?P<path>/downloads/OhMyMusic-'
    r'(?P<version>\d+(?:\.\d+)+)\.dmg)"'
)


def request(url):
    return urllib.request.Request(
        url,
        headers={"User-Agent": "Homebrew-Tap-Updater"},
    )


def get_latest_release():
    with urllib.request.urlopen(request(PRODUCT_URL), timeout=30) as response:
        page = response.read().decode()

    match = DOWNLOAD_PATTERN.search(page)
    if not match:
        raise RuntimeError("Could not find the Oh My Music DMG on the product page")

    version = match.group("version")
    url = urllib.parse.urljoin(PRODUCT_URL, match.group("path"))
    return version, url


def calculate_sha256(url):
    sha256 = hashlib.sha256()
    with urllib.request.urlopen(request(url), timeout=60) as response:
        while chunk := response.read(1024 * 1024):
            sha256.update(chunk)
    return sha256.hexdigest()


def set_github_env(name, value):
    if "GITHUB_ENV" in os.environ:
        with open(os.environ["GITHUB_ENV"], "a") as env_file:
            env_file.write(f"{name}={value}\n")


def main():
    cask_path = "Casks/oh-my-music.rb"
    with open(cask_path) as cask_file:
        content = cask_file.read()

    version_match = re.search(r'version "([^"]+)"', content)
    checksum_match = re.search(r'sha256 "([a-f0-9]+)"', content)
    if not version_match or not checksum_match:
        raise RuntimeError("Could not parse the current version and checksum")

    current_version = version_match.group(1)
    current_checksum = checksum_match.group(1)
    latest_version, download_url = get_latest_release()
    latest_checksum = calculate_sha256(download_url)

    print(f"Current version:  {current_version}")
    print(f"Latest version:   {latest_version}")
    print(f"Current checksum: {current_checksum}")
    print(f"Latest checksum:  {latest_checksum}")
    if current_version == latest_version and current_checksum == latest_checksum:
        print("Cask is already up to date.")
        set_github_env("UPDATE_NEEDED", "false")
        return

    content = re.sub(
        r'version "[^"]+"',
        f'version "{latest_version}"',
        content,
        count=1,
    )
    content, count = re.subn(
        r'sha256 "[a-f0-9]+"',
        f'sha256 "{latest_checksum}"',
        content,
        count=1,
    )
    if count != 1:
        raise RuntimeError("Could not update the checksum")

    with open(cask_path, "w") as cask_file:
        cask_file.write(content)

    print(f"Updated {cask_path} to version {latest_version}")
    set_github_env("LATEST_VERSION", latest_version)
    set_github_env("UPDATE_NEEDED", "true")


if __name__ == "__main__":
    main()
