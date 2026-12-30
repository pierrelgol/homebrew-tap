class Zust < Formula
  desc "Disk usage as a tree, like dust"
  homepage "https://github.com/pierrelgol/zust"
  url "https://github.com/pierrelgol/zust/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "f94a28f3138401a21a4cd93bce6689b126a68d97237e54054b2b12e334ec34b0"
  license "MIT"
  head "https://github.com/pierrelgol/zust.git", branch: "main"

  depends_on "zig" => :build

  def install
    system "zig", "build", *std_zig_args
  end

  test do
    (testpath/"file").write("a" * 5000)
    assert_match "5000B", shell_output("#{bin}/zust -P -s -o b #{testpath}/file")
    assert_match version.to_s, shell_output("#{bin}/zust --version")
  end
end
