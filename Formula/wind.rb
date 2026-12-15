# Generated surface — written by the wind publish pipeline from tag v0.7.1.
# A hand edit is drift by definition; changes belong in the generator
# (scripts/generate-formula.ts in the source repo).
class Wind < Formula
  desc "CLI for bracketing work sessions and connecting them to Wind Stream"
  homepage "https://github.com/windstreamai/wind-cli"
  version "0.7.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/windstreamai/wind-cli/releases/download/v0.7.1/wind-darwin-arm64"
      sha256 "76f2945877e8886e105dfdcf13214c3c293110b64d1f34fa7a93407c626f75bb"

      resource "afc" do
        url "https://github.com/windstreamai/wind-cli/releases/download/v0.7.1/afc-darwin-arm64"
        sha256 "6b39d42be631c069058ffbac81b4160a9af71ad5406abef1784d5a21db0a64c8"
      end

      resource "hourglass" do
        url "https://github.com/windstreamai/wind-cli/releases/download/v0.7.1/hourglass-darwin-arm64"
        sha256 "ad41be5fc9f8156c15bd44bd0f2c774617a5f5bd9efd1c5948ed5b63d3eac5c1"
      end
    end
    on_intel do
      url "https://github.com/windstreamai/wind-cli/releases/download/v0.7.1/wind-darwin-x64"
      sha256 "41c96e80ec3e054201aa06118bdb825d15cd0539c588dc947da7c34573ce8fa4"

      resource "afc" do
        url "https://github.com/windstreamai/wind-cli/releases/download/v0.7.1/afc-darwin-x64"
        sha256 "5fdba02b61d57a786213e3e2cc0660588df20e0d48b50a9538618389e5b6952d"
      end

      resource "hourglass" do
        url "https://github.com/windstreamai/wind-cli/releases/download/v0.7.1/hourglass-darwin-x64"
        sha256 "ee840c8b73391e1b5646f4b97cd045660ce296ec51b54fc78f9f6f4a26cbe2ee"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/windstreamai/wind-cli/releases/download/v0.7.1/wind-linux-x64"
      sha256 "9230dcd96c6a14ec30fa513c5dff95c519eb264d808ce3f3d128f00b029e9cef"

      resource "afc" do
        url "https://github.com/windstreamai/wind-cli/releases/download/v0.7.1/afc-linux-x64"
        sha256 "49cc5a64eb415650201f7cf04d51a3cdbd7692d8a98b53ee79a37d293914cfff"
      end

      resource "hourglass" do
        url "https://github.com/windstreamai/wind-cli/releases/download/v0.7.1/hourglass-linux-x64"
        sha256 "e3c5cbe1f1df6933b88713af449be6edc2ac6e07d2a6a17b805d23bb60d9b4e7"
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
    assert_match "0.5.1", shell_output("#{bin}/hourglass -V")
  end
end
