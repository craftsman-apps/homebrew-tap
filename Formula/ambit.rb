class Ambit < Formula
  desc "Enterprise control proxy for AI agents: install, check and validate Ambit"
  homepage "https://ambitproject.dev"
  version "0.8.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.8.2/ambit_darwin_arm64.tar.gz"
      sha256 "52694517cdf07f3584f734fede5302a80b58a71802a4649a77c9e85ea771580a"
    end
    on_intel do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.8.2/ambit_darwin_amd64.tar.gz"
      sha256 "ed5cd763d1eb59137d4e45f0a562c8e2f3c8a2d9439787886f5b2dc3e6c26caf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.8.2/ambit_linux_arm64.tar.gz"
      sha256 "9bf0137775d69229dfbe5f4fffe75e3a0f6e851ac783aa822a0045c3a0371fa0"
    end
    on_intel do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.8.2/ambit_linux_amd64.tar.gz"
      sha256 "66448a5d6481eb7b049881915cb8548ac37448a4ea9f45f0609fd1203b269bcf"
    end
  end

  def install
    bin.install "ambit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ambit version --kubeconfig /dev/null")
  end
end
