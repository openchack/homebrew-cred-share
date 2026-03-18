class CredShare < Formula
  desc "Secure credential sharing CLI tool"
  homepage "https://github.com/openchack/cred-share"
  url "https://github.com/openchack/cred-share/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "5512954636e87923f17164a9af924db4e4da7e869493044eb085a008376275cb"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w"), "-o", "cred-share", "main.go"
    bin.install "cred-share"
  end

  test do
    # Test that the command runs and shows help
    shell_output("#{bin}/cred-share help")
    assert_match(/cred-share - Secure credential sharing tool/, shell_output("#{bin}/cred-share help"))
    
    # Test keygen command
    system "#{bin}/cred-share", "keygen", "--force"
    assert_predicate Dir["#{Dir.home}/.cred-share/private_key"], :exist?
    assert_predicate Dir["#{Dir.home}/.cred-share/public_key"], :exist?
  end
end
