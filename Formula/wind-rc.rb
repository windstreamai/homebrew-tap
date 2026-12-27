# Generated surface — written by the wind publish pipeline from tag v1.0.0-rc.2.
# A hand edit is drift by definition; changes belong in the generator
# (scripts/generate-formula.ts in the source repo).
class WindRc < Formula
  desc "Pre-release CLI for bracketing work sessions and connecting them to Wind Stream"
  homepage "https://github.com/windstreamai/wind-cli"
  version "1.0.0-rc.2"
  license :cannot_represent
  conflicts_with "wind", because: "both install wind, afc, and hourglass binaries"

  on_macos do
    on_arm do
      url "https://github.com/windstreamai/wind-cli/releases/download/v1.0.0-rc.2/wind-darwin-arm64"
      sha256 "b207ffe764223096dc6109b3df03c90f06b5753c17226ebade77368d6e997c91"

      resource "afc" do
        url "https://github.com/windstreamai/wind-cli/releases/download/v1.0.0-rc.2/afc-darwin-arm64"
        sha256 "e8892992af239fd9c14a5723501c80ded29ba1ca42b9dd68a0fd7aeaf3e8c91e"
      end

      resource "hourglass" do
        url "https://github.com/windstreamai/wind-cli/releases/download/v1.0.0-rc.2/hourglass-darwin-arm64"
        sha256 "7914f852795a552fa8c35cc599503cc35f211627920d106c2d29bf0829f63597"
      end
    end
    on_intel do
      url "https://github.com/windstreamai/wind-cli/releases/download/v1.0.0-rc.2/wind-darwin-x64"
      sha256 "dcbde5b49297bfbdadb820704dda0cf0464d714c948640a9e36418fff18e7502"

      resource "afc" do
        url "https://github.com/windstreamai/wind-cli/releases/download/v1.0.0-rc.2/afc-darwin-x64"
        sha256 "26c6e3244171fccf8e66e23d1f9daa1d3e108d2714dada91f4efb9287951d597"
      end

      resource "hourglass" do
        url "https://github.com/windstreamai/wind-cli/releases/download/v1.0.0-rc.2/hourglass-darwin-x64"
        sha256 "4d9812f2b656f2d5122d86d72127f0e1933983572c980b9ba97efd55afac12db"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/windstreamai/wind-cli/releases/download/v1.0.0-rc.2/wind-linux-x64"
      sha256 "2f5ac352b7ba09bfdfedf1727fef23a362a2b96b76fc907a1e47602447dcda13"

      resource "afc" do
        url "https://github.com/windstreamai/wind-cli/releases/download/v1.0.0-rc.2/afc-linux-x64"
        sha256 "d63b5ef0bc757428e852fd80f476ce5dc59e3fe545ab1a8ae85087a7048169f7"
      end

      resource "hourglass" do
        url "https://github.com/windstreamai/wind-cli/releases/download/v1.0.0-rc.2/hourglass-linux-x64"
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
