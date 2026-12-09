class CcDownloader < Formula
  desc "Polite and user-friendly downloader for Common Crawl data"
  homepage "https://github.com/commoncrawl/cc-downloader"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/commoncrawl/cc-downloader/releases/download/v1.1.2/cc-downloader-v1.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "1008492bd88b388c4aec55fe15cc5694b542517dd3a7fd7e69d1a58c1089dd38"
    end
    on_intel do
      url "https://github.com/commoncrawl/cc-downloader/releases/download/v1.1.2/cc-downloader-v1.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "ec65451eaa303c7c10fc0d4064fcc1b62353fc742613c3b99cae9cc8522685e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/commoncrawl/cc-downloader/releases/download/v1.1.2/cc-downloader-v1.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "98031a6963172c45fee790078d383ae2a239cbb80824f6d5c6ace62f7e41418a"
    end
    on_intel do
      url "https://github.com/commoncrawl/cc-downloader/releases/download/v1.1.2/cc-downloader-v1.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "80f584c54eb7a4d52f814f95e5b92727fa69eb8c0a435a519d1bfff51a1050a3"
    end
  end

  def install
    bin.install "cc-downloader"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cc-downloader --version")
    assert_match "download-paths", shell_output("#{bin}/cc-downloader --help")
  end
end
