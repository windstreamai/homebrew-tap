# Generated surface — written by the wind publish pipeline from tag v0.7.0.
# A hand edit is drift by definition; changes belong in the generator
# (scripts/generate-formula.ts in the source repo).
class Wind < Formula
  desc "CLI for bracketing work sessions and connecting them to Wind Stream"
  homepage "https://github.com/windstreamai/wind-cli"
  version "0.7.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/windstreamai/wind-cli/releases/download/v0.7.0/wind-darwin-arm64"
      sha256 "577bd747ceef0b17a2b15ab641604656863289081fbb5fde63268c234b176d16"
    end
    on_intel do
      url "https://github.com/windstreamai/wind-cli/releases/download/v0.7.0/wind-darwin-x64"
      sha256 "7f4ea60ec055e954d4fc5c83d4d4d4bc6a81c1b57b360fbb8f9382dd47a95123"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/windstreamai/wind-cli/releases/download/v0.7.0/wind-linux-x64"
      sha256 "5ac0d7d4ba5ada190a5205ced24a2fde22be649efff11f5ef5303f8cced43088"
    end
  end

  def install
    bin.install Dir["wind-*"].first => "wind"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wind --version")
  end
end
