class Zust < Formula
  desc "Disk usage as a tree, like dust"
  homepage "https://github.com/pierrelgol/zust"
  url "https://github.com/pierrelgol/zust/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "3cf3c335decee72a8aba1b2feb9d9906abc0ace7b9a780a93d2078a386665354"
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
