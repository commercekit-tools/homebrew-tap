class Commercekit < Formula
  desc "SAP Commerce developer tools for terminals and CI"
  homepage "https://commercekit.tools"
  version "0.1.0-preview.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/commercekit-tools/cli/releases/download/cli-v#{version}/commercekit-v#{version}-darwin-arm64.tar.gz"
      sha256 "c373d41d6632824edf4d0f8bd9af2331447d42c0193dee46003038e527b18c92"
    end

    on_intel do
      url "https://github.com/commercekit-tools/cli/releases/download/cli-v#{version}/commercekit-v#{version}-darwin-x64.tar.gz"
      sha256 "3ddd18a9f5d3b9bb6c006da8a26e8d8a8a837129bff25322127b317b9c49aabd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/commercekit-tools/cli/releases/download/cli-v#{version}/commercekit-v#{version}-linux-arm64.tar.gz"
      sha256 "9fc60ee13e2be606e9717961c0497e4c66e38f3b076f1b14d37a23701c5215fe"
    end

    on_intel do
      url "https://github.com/commercekit-tools/cli/releases/download/cli-v#{version}/commercekit-v#{version}-linux-x64.tar.gz"
      sha256 "871d51494f79d9878a8764884a788754b5b5963b867bf88e376da250d1c28c7c"
    end
  end

  def install
    bin.install "commercekit"
    pkgshare.install "LICENSE", "THIRD_PARTY_NOTICES", "README.txt"
  end

  def caveats
    message = <<~EOS
      CommerceKit CLI #{version} is a developer preview.
      Release artifacts are SHA-256 verified by Homebrew.
      Documentation: https://commercekit.tools
    EOS

    if OS.mac?
      message += <<~EOS

        The macOS binary is unsigned and is not Apple-notarized.
      EOS
    end

    message
  end

  test do
    assert_equal "#{version}\n", shell_output("#{bin}/commercekit --version")
    system bin/"commercekit", "cron", "explain", "0 0 2 * * ?"
  end
end
