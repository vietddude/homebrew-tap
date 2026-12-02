class Modvac < Formula
  desc "pnpm-style storage for the Go module cache: prune and dedupe"
  homepage "https://github.com/vietddude/modvac"
  url "https://github.com/vietddude/modvac/archive/refs/tags/v0.2.3.tar.gz"
  sha256 "d251acbc7843fdb627cef52dcc75d248fb17aee34466f9c390e27473f02382dd"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args
  end

  test do
    assert_match "modvac", shell_output("#{bin}/modvac 2>&1", 2)
    assert_match "modvac dedupe -new", shell_output("#{bin}/modvac init")
  end
end
