class Modvac < Formula
  desc "pnpm-style storage for the Go module cache: prune and dedupe"
  homepage "https://github.com/vietddude/modvac"
  url "https://github.com/vietddude/modvac/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "8d7d91c61f6ca1610d5925e66f0c544fb5a30b309ff30f1d4b207d9e40713ee6"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "modvac", shell_output("#{bin}/modvac 2>&1", 2)
    assert_match "modvac dedupe -new", shell_output("#{bin}/modvac init")
  end
end
