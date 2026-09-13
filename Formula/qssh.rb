class Qssh < Formula
  desc "Post-quantum secure shell (Falcon/FN-DSA, SPHINCS+/SLH-DSA, ML-KEM)"
  homepage "https://github.com/Paraxiom/qssh"
  url "https://github.com/Paraxiom/qssh/archive/refs/tags/v0.4.2.tar.gz"
  sha256 "b8b9b5687eecf1134a2725f1974ecbcf54d91e1eb9081a83f9b7a01ae92b46bf"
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
