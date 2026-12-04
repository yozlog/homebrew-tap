#!/usr/bin/env python3
import hashlib
import json
import os
import re
import urllib.request


RELEASE_URL = "https://api.github.com/repos/thisnick/agent-wechat/releases/latest"


def github_request(url):
    headers = {
        "Accept": "application/vnd.github+json",
        "User-Agent": "Homebrew-Tap-Updater",
        "X-GitHub-Api-Version": "2022-11-28",
    }
    if url.startswith("https://api.github.com/") and (
        token := os.environ.get("GITHUB_TOKEN")
    ):
        headers["Authorization"] = f"Bearer {token}"

    return urllib.request.Request(url, headers=headers)


def get_latest_release():
    with urllib.request.urlopen(github_request(RELEASE_URL), timeout=30) as response:
        release = json.loads(response.read().decode())

    tag = release["tag_name"]
    version_match = re.fullmatch(r"v?(\d+(?:\.\d+)+)", tag)
    if not version_match:
        raise RuntimeError(f"Unexpected release tag: {tag}")

    version = version_match.group(1)
    asset_name = f"AgentWechat-v{version}-macos-arm64.dmg"
    asset = next(
        (candidate for candidate in release["assets"] if candidate["name"] == asset_name),
        None,
    )
    if asset is None:
        raise RuntimeError(f"Release {tag} is missing {asset_name}")

    return version, asset


def calculate_sha256(asset):
    digest = asset.get("digest")
    if digest and re.fullmatch(r"sha256:[a-f0-9]{64}", digest):
        return digest.removeprefix("sha256:")

    sha256 = hashlib.sha256()
    with urllib.request.urlopen(
        github_request(asset["browser_download_url"]), timeout=120
    ) as response:
        while chunk := response.read(1024 * 1024):
            sha256.update(chunk)
    return sha256.hexdigest()


def set_github_env(name, value):
    if "GITHUB_ENV" in os.environ:
        with open(os.environ["GITHUB_ENV"], "a") as env_file:
            env_file.write(f"{name}={value}\n")


def main():
    cask_path = "Casks/agent-wechat.rb"
    with open(cask_path) as cask_file:
        content = cask_file.read()

    version_match = re.search(r'version "([^"]+)"', content)
    checksum_match = re.search(r'sha256 "([a-f0-9]{64})"', content)
    if not version_match or not checksum_match:
        raise RuntimeError("Could not parse the current version and checksum")

    current_version = version_match.group(1)
    current_checksum = checksum_match.group(1)
    latest_version, asset = get_latest_release()
    latest_checksum = calculate_sha256(asset)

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
        r'sha256 "[a-f0-9]{64}"',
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
