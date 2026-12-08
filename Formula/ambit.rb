class Ambit < Formula
  desc "Enterprise control proxy for AI agents: install, check and validate Ambit"
  homepage "https://ambitproject.dev"
  version "0.7.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.7.1/ambit_darwin_arm64.tar.gz"
      sha256 "cc9eae578801893f0870f3dc6944ac633e9bba7c32e62dbf58f7fce41a5394e5"
    end
    on_intel do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.7.1/ambit_darwin_amd64.tar.gz"
      sha256 "6a1c431c1f5da4c2f659f579f2112e0def35f49427b32ddf4d458ce49b5ca6c4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.7.1/ambit_linux_arm64.tar.gz"
      sha256 "900ff018cc1b7c4d96ce234be63efacca17022d5321601586a37e34f409871a4"
    end
    on_intel do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.7.1/ambit_linux_amd64.tar.gz"
      sha256 "2b9826316205752694871f8d121c141bf41929832f660bb67b3e43ec05686858"
    end
  end

  def install
    bin.install "ambit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ambit version --kubeconfig /dev/null")
  end
end
