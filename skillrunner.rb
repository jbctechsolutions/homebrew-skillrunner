# typed: false
# frozen_string_literal: true

# Skillrunner Homebrew Formula
# Auto-generated for v1.0.0-beta
class Skillrunner < Formula
  desc "Local-first AI workflow orchestration with intelligent model routing"
  homepage "https://github.com/jbctechsolutions/skillrunner"
  version "1.0.0-beta"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/jbctechsolutions/skillrunner/releases/download/v1.0.0-beta/skillrunner_1.0.0-beta_Darwin_x86_64.tar.gz"
      sha256 "950187e4378cdc07c47e97b5d48a1f5723a97ab76abe512388873dc47ca4ed0b"
    end
    on_arm do
      url "https://github.com/jbctechsolutions/skillrunner/releases/download/v1.0.0-beta/skillrunner_1.0.0-beta_Darwin_arm64.tar.gz"
      sha256 "b5aac268cd762348898cae6b5c1d20bb7b3493a82b46578a34fcc229f86929ab"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jbctechsolutions/skillrunner/releases/download/v1.0.0-beta/skillrunner_1.0.0-beta_Linux_x86_64.tar.gz"
      sha256 "7e550891d52898fbe28aeb075ae29222a8bbe94e7b92dfd858f18027cfbc5409"
    end
    on_arm do
      url "https://github.com/jbctechsolutions/skillrunner/releases/download/v1.0.0-beta/skillrunner_1.0.0-beta_Linux_arm64.tar.gz"
      sha256 "857796a56b5dc966ddc39b4c95cbb3f4432875d13cd442fd14ea2e27ecebaa39"
    end
  end

  def install
    bin.install "skillrunner"
    bin.install_symlink "skillrunner" => "sr"
  end

  test do
    system "#{bin}/skillrunner", "--version"
    system "#{bin}/sr", "--version"
  end

  def caveats
    <<~EOS
      Skillrunner requires Ollama for local models.
      Install with: brew install ollama

      Then pull models:
        ollama pull qwen2.5:14b

      Get started:
        skillrunner list   # or: sr list
        skillrunner status # or: sr status
    EOS
  end
end
