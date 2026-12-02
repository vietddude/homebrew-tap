class Modvac < Formula
  desc "pnpm-style storage for the Go module cache: prune and dedupe"
  homepage "https://github.com/vietddude/modvac"
  url "https://github.com/vietddude/modvac/archive/refs/tags/v0.2.2.tar.gz"
  sha256 "7de210660fb8732dfcdb29d08b3dce37f3f2eebf1b3a95e162094ba434bf90aa"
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
