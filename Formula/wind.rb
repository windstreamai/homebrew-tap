# Generated surface — written by the wind publish pipeline from tag v0.6.1.
# A hand edit is drift by definition; changes belong in the generator
# (scripts/generate-formula.ts in the source repo).
class Wind < Formula
  desc "CLI for bracketing work sessions and connecting them to Wind Stream"
  homepage "https://github.com/windstreamai/wind-cli"
  version "0.6.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/windstreamai/wind-cli/releases/download/v0.6.1/wind-darwin-arm64"
      sha256 "137321404536d83e40b9cd7d4f8f1fb254c6917568ae9fc5a7dac9427394f269"
    end
    on_intel do
      url "https://github.com/windstreamai/wind-cli/releases/download/v0.6.1/wind-darwin-x64"
      sha256 "d2fab51e5e7ded3bca62fadb75e00764ba90251ce7fc4a2472f5bd698539a316"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/windstreamai/wind-cli/releases/download/v0.6.1/wind-linux-x64"
      sha256 "5ead4517cfe0a8e7ae3e25dd1d675e4f6d97c1f3af0f21d3d8d55cdfaea83a06"
    end
  end

  def install
    bin.install Dir["wind-*"].first => "wind"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wind --version")
  end
end
