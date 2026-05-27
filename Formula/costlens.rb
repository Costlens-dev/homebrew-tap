class Costlens < Formula
  desc "AI ROI measurement proxy for engineering teams"
  homepage "https://costlens.dev"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Costlens-dev/prompt-craft/releases/download/cli-v0.1.0/costlens_darwin_arm64.tar.gz"
      sha256 "21fc4b01b09658842a138619c67e32324c613525bdd7ab13782e769e5dc794e6"
    end
    on_intel do
      url "https://github.com/Costlens-dev/prompt-craft/releases/download/cli-v0.1.0/costlens_darwin_amd64.tar.gz"
      sha256 "8ee6a2e76dfdb761200fa90eb8eb26f371ba6ac9107fb7728c14570d90255787"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Costlens-dev/prompt-craft/releases/download/cli-v0.1.0/costlens_linux_arm64.tar.gz"
      sha256 "50d4f9e32eccc03aa01c566216b56f3797a8a0fd3acd8044b32845408eed78bd"
    end
    on_intel do
      url "https://github.com/Costlens-dev/prompt-craft/releases/download/cli-v0.1.0/costlens_linux_amd64.tar.gz"
      sha256 "fd1cf9fd7c642946ea8e15f603fcc82da8b09c7aeacf7b92c07e8d15d7d66bfb"
    end
  end

  def install
    bin.install "costlens"
  end

  test do
    assert_match "CostLens", shell_output("#{bin}/costlens --help 2>&1", 2)
  end

  def caveats
    <<~EOS
      To start the proxy:
        costlens start --key YOUR_COSTLENS_KEY

      Then set your environment:
        export ANTHROPIC_BASE_URL=http://127.0.0.1:19456
        export OPENAI_BASE_URL=http://127.0.0.1:19456

      Get your key at https://costlens.dev/settings/mcp-keys
    EOS
  end
end
