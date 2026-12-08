class CcDownloader < Formula
  desc "Polite and user-friendly downloader for Common Crawl data"
  homepage "https://github.com/commoncrawl/cc-downloader"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/commoncrawl/cc-downloader/releases/download/v1.1.1/cc-downloader-v1.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "1519c364e6951c71527181c20e6b8ec15ffa546a93d81a9c06ec3f2b853c761a"
    end
    on_intel do
      url "https://github.com/commoncrawl/cc-downloader/releases/download/v1.1.1/cc-downloader-v1.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "aab6d2299d4da6d6c75c8fa1062a2a8b79e87b05ce59e0c639fffb5adccc412b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/commoncrawl/cc-downloader/releases/download/v1.1.1/cc-downloader-v1.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "272bed999e2cfbe2a8cb3581f6e8cce54a43634ee26cad00884825c6935432d0"
    end
    on_intel do
      url "https://github.com/commoncrawl/cc-downloader/releases/download/v1.1.1/cc-downloader-v1.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "296f441c55243ebc229e62bf98a3418b8ca55b02d4e1e4d80509fb36b9f9ccf2"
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
