class Ambit < Formula
  desc "Enterprise control proxy for AI agents: install, check and validate Ambit"
  homepage "https://ambitproject.dev"
  version "0.9.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.9.0/ambit_darwin_arm64.tar.gz"
      sha256 "b418a312988b8494d390f72393b1ad703dbb97527cf8a7b9c0c8734cace40404"
    end
    on_intel do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.9.0/ambit_darwin_amd64.tar.gz"
      sha256 "be209d478794a40e52efc487891a3dfb5eda8585d0e73fd37dc2948a6a7a48df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.9.0/ambit_linux_arm64.tar.gz"
      sha256 "f5cfb3eb3bb8453d71ba853e6802cc95b29597c6a275ce8d1154d4896d9a5d6d"
    end
    on_intel do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.9.0/ambit_linux_amd64.tar.gz"
      sha256 "f8417587aa0ad920033544e358cef474419306764e3b99d1b75f2cd8e6c65aef"
    end
  end

  def install
    bin.install "ambit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ambit version --kubeconfig /dev/null")
  end
end
