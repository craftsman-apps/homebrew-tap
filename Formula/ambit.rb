class Ambit < Formula
  desc "Enterprise control proxy for AI agents: install, check and validate Ambit"
  homepage "https://ambitproject.dev"
  version "0.10.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.10.0/ambit_darwin_arm64.tar.gz"
      sha256 "07534c60107a9d5b2eaab4781dbe077f53b66e0b6105c5e3a487dda1a6af3e29"
    end
    on_intel do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.10.0/ambit_darwin_amd64.tar.gz"
      sha256 "7e5034773ab52fe72fe96a421047ac03f51772988f0d8dc71db92ef408e3ea36"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.10.0/ambit_linux_arm64.tar.gz"
      sha256 "1f5fffc797a796edfdd4fb4303061542130715942af85278ca64cae4fcada939"
    end
    on_intel do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.10.0/ambit_linux_amd64.tar.gz"
      sha256 "19fa9aac2b35c526c6ea4ce74d9184861ccf476f407ab88f89786a8d9b554cbd"
    end
  end

  def install
    bin.install "ambit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ambit version --kubeconfig /dev/null")
  end
end
