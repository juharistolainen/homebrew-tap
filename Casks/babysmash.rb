cask "babysmash" do
  version "1.0.3"
  sha256 "55a49f4f94c50ceba47ee2d58e343b3b05ff2962d502dd4ff493b6fc321cfdcc"

  url "https://github.com/juharistolainen/BabySmash/releases/download/v#{version}/BabySmash_#{version}_aarch64.dmg"
  name "BabySmash"
  desc "Keyboard smash play for babies"
  homepage "https://github.com/juharistolainen/BabySmash"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "BabySmash.app"

  zap trash: [
    "~/Library/Caches/com.babysmash.app",
    "~/Library/WebKit/com.babysmash.app",
  ]

  caveats <<~EOS
    BabySmash is not notarized by Apple yet, so macOS blocks its first launch.
    To allow it, try to open BabySmash once, then go to
      System Settings > Privacy & Security
    and choose "Open Anyway".

    Baby Lock also needs the Accessibility permission, in
      System Settings > Privacy & Security > Accessibility
    To unlock, hold Esc for 2 seconds.
  EOS
end
