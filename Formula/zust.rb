class Zust < Formula
  desc "Disk usage as a tree, like dust"
  homepage "https://github.com/pierrelgol/zust"
  url "https://github.com/pierrelgol/zust/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "92a231c80ff3d1159972aa75f31a8a00889c7c99deb32ac57656bca216cdaeb4"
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
