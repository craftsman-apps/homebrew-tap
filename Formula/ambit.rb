class Ambit < Formula
  desc "Enterprise control proxy for AI agents: install, check and validate Ambit"
  homepage "https://ambitproject.dev"
  version "0.8.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.8.3/ambit_darwin_arm64.tar.gz"
      sha256 "bd430ce2d6ca2df6510b8a65d5cacca267543245b6a44313c9ab9283a8c43442"
    end
    on_intel do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.8.3/ambit_darwin_amd64.tar.gz"
      sha256 "d80f490395fddb5f152e6e054131b552ae64aae92381ff66093bdbc4e2d83bb8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.8.3/ambit_linux_arm64.tar.gz"
      sha256 "7e6126cf61e680b752a908a33242e13dff5150d491e31bea1e8f5904ae1c77cc"
    end
    on_intel do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.8.3/ambit_linux_amd64.tar.gz"
      sha256 "cff1c241a8802a6bcdfd97a828a401b1a8d99d1815b0ba22f7f25019b6a3c8eb"
    end
  end

  def install
    bin.install "ambit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ambit version --kubeconfig /dev/null")
  end
end
