class Zust < Formula
  desc "Disk usage as a tree, like dust"
  homepage "https://github.com/pierrelgol/zust"
  url "https://github.com/pierrelgol/zust/archive/refs/tags/v0.1.3.tar.gz"
  sha256 "023cafff2de917310980ef5dbdfdf84c701409303d8fbf45423a5b1de52ad32d"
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
