class Qssh < Formula
  desc "Post-quantum secure shell (Falcon/FN-DSA, SPHINCS+/SLH-DSA, ML-KEM)"
  homepage "https://github.com/Paraxiom/qssh"
  url "https://github.com/Paraxiom/qssh/archive/refs/tags/v0.4.1.tar.gz"
  sha256 "64058b792b19a57ba9ef54858ad610fd58b7e804e55b761c59e93cbb8dac8a96"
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
