class Modvac < Formula
  desc "pnpm-style storage for the Go module cache: prune and dedupe"
  homepage "https://github.com/vietddude/modvac"
  url "https://github.com/vietddude/modvac/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "ac21c18c685490efad69f94915c04247f78efadba88620476d2d92b94b40248b"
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
