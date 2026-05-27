class Costlens < Formula
  desc "AI ROI measurement proxy for engineering teams"
  homepage "https://costlens.dev"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Costlens-dev/prompt-craft/releases/download/cli-v0.1.0/costlens_darwin_arm64.tar.gz"
      sha256 "PLACEHOLDER"
    end
    on_intel do
      url "https://github.com/Costlens-dev/prompt-craft/releases/download/cli-v0.1.0/costlens_darwin_amd64.tar.gz"
      sha256 "PLACEHOLDER"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Costlens-dev/prompt-craft/releases/download/cli-v0.1.0/costlens_linux_arm64.tar.gz"
      sha256 "PLACEHOLDER"
    end
    on_intel do
      url "https://github.com/Costlens-dev/prompt-craft/releases/download/cli-v0.1.0/costlens_linux_amd64.tar.gz"
      sha256 "PLACEHOLDER"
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
