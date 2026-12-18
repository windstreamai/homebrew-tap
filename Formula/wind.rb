# Generated surface — written by the wind publish pipeline from tag v0.8.0.
# A hand edit is drift by definition; changes belong in the generator
# (scripts/generate-formula.ts in the source repo).
class Wind < Formula
  desc "CLI for bracketing work sessions and connecting them to Wind Stream"
  homepage "https://github.com/windstreamai/wind-cli"
  version "0.8.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/windstreamai/wind-cli/releases/download/v0.8.0/wind-darwin-arm64"
      sha256 "111da70c5f0f28ed3f78dc4cb9e8149c665eb9e7ccc0d7fdda28731c52bcde92"

      resource "afc" do
        url "https://github.com/windstreamai/wind-cli/releases/download/v0.8.0/afc-darwin-arm64"
        sha256 "aa317f0ae9015cc9cc971ae2cac9daf67186c1298f992d135011e438fef23a88"
      end

      resource "hourglass" do
        url "https://github.com/windstreamai/wind-cli/releases/download/v0.8.0/hourglass-darwin-arm64"
        sha256 "a927bfb8477b6ba46ea2be590e5740d889e8b17b7a2f0aeca1c5f912eee6661e"
      end
    end
    on_intel do
      url "https://github.com/windstreamai/wind-cli/releases/download/v0.8.0/wind-darwin-x64"
      sha256 "0410229f17dd3f4874f42eede2c510846d830ed62ec69dfff0f5f250a036fcc9"

      resource "afc" do
        url "https://github.com/windstreamai/wind-cli/releases/download/v0.8.0/afc-darwin-x64"
        sha256 "85a55c4688a8501f75625a59186479f7cce1f2169ff4160c026cd4bd95646868"
      end

      resource "hourglass" do
        url "https://github.com/windstreamai/wind-cli/releases/download/v0.8.0/hourglass-darwin-x64"
        sha256 "92b628d23c87b1a62ebf952e253baa2a151f11fa96c84e815d83a905bc6bca73"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/windstreamai/wind-cli/releases/download/v0.8.0/wind-linux-x64"
      sha256 "e79c262b1b75300686fe0c003ac4b76c830d8997c1dbe628926bb6b4d639a01a"

      resource "afc" do
        url "https://github.com/windstreamai/wind-cli/releases/download/v0.8.0/afc-linux-x64"
        sha256 "d289cf3e30bb3767dfb22f2e9d26d11be7bfa40830acf0b54c0b29efea4fadeb"
      end

      resource "hourglass" do
        url "https://github.com/windstreamai/wind-cli/releases/download/v0.8.0/hourglass-linux-x64"
        sha256 "9b00b62aab8d5f6ff0fc7cfa6a1b94f8fb5271e4f1e76f6074c876e1c4966b66"
      end
    end
  end

  def install
    bin.install Dir["wind-*"].first => "wind"
    libexec_bin = libexec/"bin"
    resource("afc").stage { libexec_bin.install Dir["afc-*"].first => "afc" }
    resource("hourglass").stage { libexec_bin.install Dir["hourglass-*"].first => "hourglass" }
    chmod 0755, [libexec_bin/"afc", libexec_bin/"hourglass"]
    bin.install_symlink [libexec_bin/"afc", libexec_bin/"hourglass"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wind --version")
    assert_match "0.6.2", shell_output("#{bin}/afc -V")
    assert_match "0.6.0", shell_output("#{bin}/hourglass -V")
  end
end
