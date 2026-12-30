# Generated surface — written by the wind publish pipeline from tag v1.0.0-rc.3.
# A hand edit is drift by definition; changes belong in the generator
# (scripts/generate-formula.ts in the source repo).
class WindRc < Formula
  desc "Pre-release CLI for bracketing work sessions and connecting them to Wind Stream"
  homepage "https://github.com/windstreamai/wind-cli"
  version "1.0.0-rc.3"
  license :cannot_represent
  conflicts_with "wind", because: "both install wind, afc, and hourglass binaries"

  on_macos do
    on_arm do
      url "https://github.com/windstreamai/wind-cli/releases/download/v1.0.0-rc.3/wind-darwin-arm64"
      sha256 "725af1aed50a9ab12e456ebb88ad209337a75fbcb6da6c3cf315a8fd8e01259d"

      resource "afc" do
        url "https://github.com/windstreamai/wind-cli/releases/download/v1.0.0-rc.3/afc-darwin-arm64"
        sha256 "a6274d62a49f9f71af8d273d502c2edf7b3dc0da616ababc2d9e9e423d4bacdd"
      end

      resource "hourglass" do
        url "https://github.com/windstreamai/wind-cli/releases/download/v1.0.0-rc.3/hourglass-darwin-arm64"
        sha256 "7914f852795a552fa8c35cc599503cc35f211627920d106c2d29bf0829f63597"
      end
    end
    on_intel do
      url "https://github.com/windstreamai/wind-cli/releases/download/v1.0.0-rc.3/wind-darwin-x64"
      sha256 "7de9d7206d1038739c710acf945686a643b3691c046cdd7dc84f2a572c8f6755"

      resource "afc" do
        url "https://github.com/windstreamai/wind-cli/releases/download/v1.0.0-rc.3/afc-darwin-x64"
        sha256 "660889d6df8b346f815207c822843daf1c718736db72673803111a9e2c38922d"
      end

      resource "hourglass" do
        url "https://github.com/windstreamai/wind-cli/releases/download/v1.0.0-rc.3/hourglass-darwin-x64"
        sha256 "4d9812f2b656f2d5122d86d72127f0e1933983572c980b9ba97efd55afac12db"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/windstreamai/wind-cli/releases/download/v1.0.0-rc.3/wind-linux-x64"
      sha256 "333ad7bc541a5fa8cbe359d83b1ca6ae715b238e53ed6c3b0caa15fbf1002ef0"

      resource "afc" do
        url "https://github.com/windstreamai/wind-cli/releases/download/v1.0.0-rc.3/afc-linux-x64"
        sha256 "d8c651f31654da8b5a227c8f27335d704754fd6d2b1c3f7083993f5f112eeafa"
      end

      resource "hourglass" do
        url "https://github.com/windstreamai/wind-cli/releases/download/v1.0.0-rc.3/hourglass-linux-x64"
        sha256 "8ea9db3c08cfae5257ce6cda494cce13b2ca85a464fa8d5204ff7e687e989347"
      end
    end
  end

  def install
    bin.install (Dir["wind-*"].first || Dir["*"].find { |f| File.file?(f) }) => "wind"
    libexec_bin = libexec/"bin"
    resource("afc").stage { libexec_bin.install (Dir["afc-*"].first || Dir["*"].find { |f| File.file?(f) }) => "afc" }
    resource("hourglass").stage { libexec_bin.install (Dir["hourglass-*"].first || Dir["*"].find { |f| File.file?(f) }) => "hourglass" }
    chmod 0755, [libexec_bin/"afc", libexec_bin/"hourglass"]
    bin.install_symlink [libexec_bin/"afc", libexec_bin/"hourglass"]
  end

  def caveats
    <<~EOS
      wind-rc is a pre-release channel for Wind CLI (v#{version}).
      To switch back to the stable release later:
        brew uninstall wind-rc && brew link wind && brew upgrade wind
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wind --version")
    assert_match "0.6.3", shell_output("#{bin}/afc -V")
    assert_match "0.6.0", shell_output("#{bin}/hourglass -V")
  end
end
