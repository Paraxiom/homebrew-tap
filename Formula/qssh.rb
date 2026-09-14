class Qssh < Formula
  desc "Post-quantum secure shell (Falcon/FN-DSA, SPHINCS+/SLH-DSA, ML-KEM)"
  homepage "https://github.com/Paraxiom/qssh"
  url "https://github.com/Paraxiom/qssh/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "f1c9314a595856abd5187ee98967e5c21d6cfbd37e59dde5b7b220a7c37446e2"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/Paraxiom/qssh.git", branch: "main"

  depends_on "rust" => :build

  def install
    # Installs all qssh binaries (qssh, qsshd, qscp, qssh-keygen,
    # qssh-passwd, qssh-agent, qssh-sign, qssh-add, qssh-node).
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/qssh --version")
  end
end
