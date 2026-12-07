class Ambit < Formula
  desc "Enterprise control proxy for AI agents: install, check and validate Ambit"
  homepage "https://ambitproject.dev"
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.7.0/ambit_darwin_arm64.tar.gz"
      sha256 "65dc0a7624f55d1008cdb4e51d05ff227f37db2833b959c73837efeb4d5a2d02"
    end
    on_intel do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.7.0/ambit_darwin_amd64.tar.gz"
      sha256 "c3d3614321948d9c128530dd3a9917ab046b3e7e6c3288c680f9f03e44edd3c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.7.0/ambit_linux_arm64.tar.gz"
      sha256 "0215196be87d53cf8be9a5cecade6e51e2fd0b50995bbecf2701e5b700f67d26"
    end
    on_intel do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.7.0/ambit_linux_amd64.tar.gz"
      sha256 "74372779b41e0c3d6005aabc60b73626c23f55b12ddc53a2cb597f9c447c774f"
    end
  end

  def install
    bin.install "ambit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ambit version --kubeconfig /dev/null")
  end
end
