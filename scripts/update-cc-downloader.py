#!/usr/bin/env python3

import json
import re
import subprocess
from pathlib import Path

release = json.loads(subprocess.check_output([
    "gh", "api",
    "repos/commoncrawl/cc-downloader/releases/latest"
]))

tag = release["tag_name"]
version = tag.removeprefix("v")
assets = {asset["name"]: asset for asset in release["assets"]}


def asset_block(target, indent):
    name = f"cc-downloader-{tag}-{target}.tar.gz"
    asset = assets[name]
    url = asset["browser_download_url"]
    digest = asset["digest"]

    if not re.fullmatch(r"sha256:[0-9a-f]{64}", digest or ""):
        raise RuntimeError(f"Missing or invalid SHA-256 for {name}")

    sha256 = digest.removeprefix("sha256:")

    return (
        f'{indent}url "{url}"\n'
        f'{indent}sha256 "{sha256}"'
    )


formula = f'''class CcDownloader < Formula
  desc "Polite and user-friendly downloader for Common Crawl data"
  homepage "https://github.com/commoncrawl/cc-downloader"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
{asset_block("aarch64-apple-darwin", "      ")}
    end
    on_intel do
{asset_block("x86_64-apple-darwin", "      ")}
    end
  end

  on_linux do
    on_arm do
{asset_block("aarch64-unknown-linux-gnu", "      ")}
    end
    on_intel do
{asset_block("x86_64-unknown-linux-gnu", "      ")}
    end
  end

  def install
    bin.install "cc-downloader"
  end

  test do
    assert_match version.to_s, shell_output("#{{bin}}/cc-downloader --version")
    assert_match "download-paths", shell_output("#{{bin}}/cc-downloader --help")
  end
end
'''

path = Path(__file__).resolve().parents[1] / "Formula/cc-downloader.rb"
path.parent.mkdir(parents=True, exist_ok=True)
path.write_text(formula)
path.chmod(0o644)
print(f"Generated {path.name} for {tag}")
