# Generated surface — written by the wind publish pipeline from tag v0.6.0.
# A hand edit is drift by definition; changes belong in the generator
# (scripts/generate-formula.ts in the source repo).
class Wind < Formula
  desc "CLI for bracketing work sessions and connecting them to Wind Stream"
  homepage "https://github.com/windstreamai/wind-cli"
  version "0.6.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/windstreamai/wind-cli/releases/download/v0.6.0/wind-darwin-arm64"
      sha256 "73201cc0444f12e82c1276c21cff4aee9bb423513d8e6ff7ac540007ae5d68c0"
    end
    on_intel do
      url "https://github.com/windstreamai/wind-cli/releases/download/v0.6.0/wind-darwin-x64"
      sha256 "688d4336ae91ffcf8fb6737fb7c18e8623ecf2f63d3cd3ea8761c60044246ece"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/windstreamai/wind-cli/releases/download/v0.6.0/wind-linux-x64"
      sha256 "64c916e1f724b817de1c0a1335a26e0ea84891f523b422dc35a87b0975ee6417"
    end
  end

  def install
    bin.install Dir["wind-*"].first => "wind"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wind --version")
  end
end
