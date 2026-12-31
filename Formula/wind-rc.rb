# Generated surface — written by the wind publish pipeline from tag v1.0.0-rc.4.
# A hand edit is drift by definition; changes belong in the generator
# (scripts/generate-formula.ts in the source repo).
class WindRc < Formula
  desc "Pre-release CLI for bracketing work sessions and connecting them to Wind Stream"
  homepage "https://github.com/windstreamai/wind-cli"
  version "1.0.0-rc.4"
  license :cannot_represent
  conflicts_with "wind", because: "both install wind, afc, and hourglass binaries"

  on_macos do
    on_arm do
      url "https://github.com/windstreamai/wind-cli/releases/download/v1.0.0-rc.4/wind-darwin-arm64"
      sha256 "6a4eaa3b268fb0a1bdc112db6e45663f00744650b949bc04f9776b50280e5f66"

      resource "afc" do
        url "https://github.com/windstreamai/wind-cli/releases/download/v1.0.0-rc.4/afc-darwin-arm64"
        sha256 "be8ca733873dea67b30fe774177552f16a5be23012b1801da9375788ab150a81"
      end

      resource "hourglass" do
        url "https://github.com/windstreamai/wind-cli/releases/download/v1.0.0-rc.4/hourglass-darwin-arm64"
        sha256 "7914f852795a552fa8c35cc599503cc35f211627920d106c2d29bf0829f63597"
      end
    end
    on_intel do
      url "https://github.com/windstreamai/wind-cli/releases/download/v1.0.0-rc.4/wind-darwin-x64"
      sha256 "8dc80ec2159755a84190a9d72527dacc23476299fd35089082a3aed49d41c411"

      resource "afc" do
        url "https://github.com/windstreamai/wind-cli/releases/download/v1.0.0-rc.4/afc-darwin-x64"
        sha256 "d0430600e9614e0c685405ae41933d133897b4eba3d8c1d11b8981388de0ade8"
      end

      resource "hourglass" do
        url "https://github.com/windstreamai/wind-cli/releases/download/v1.0.0-rc.4/hourglass-darwin-x64"
        sha256 "4d9812f2b656f2d5122d86d72127f0e1933983572c980b9ba97efd55afac12db"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/windstreamai/wind-cli/releases/download/v1.0.0-rc.4/wind-linux-x64"
      sha256 "0adbaaa0d39c0489d668d7be2f5e672ae1b433a57e03bb70354a46fc4b181c52"

      resource "afc" do
        url "https://github.com/windstreamai/wind-cli/releases/download/v1.0.0-rc.4/afc-linux-x64"
        sha256 "98d14418f329efee81488bd16002e2f0678780f8769c20e384ae9ebd78af8be4"
      end

      resource "hourglass" do
        url "https://github.com/windstreamai/wind-cli/releases/download/v1.0.0-rc.4/hourglass-linux-x64"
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
    assert_match "0.7.0", shell_output("#{bin}/afc -V")
    assert_match "0.6.0", shell_output("#{bin}/hourglass -V")
  end
end
