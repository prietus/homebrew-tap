cask "soulseekproto" do
  version "0.1.1"
  sha256 "9dff7c6d13c22ca1cb1a7af06a13762026a6fa097568a49d9ad39d0fe6dcbcc7"

  url "https://github.com/prietus/SoulseekProto/releases/download/v#{version}/SoulseekProto-v#{version}-macOS.zip"
  name "SoulseekProto"
  desc "Native Soulseek client"
  homepage "https://github.com/prietus/SoulseekProto"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "SoulseekProto.app"

  # Settings, chats, wishlist and transfer history. Downloaded music is left
  # alone, and the password stays in the Keychain.
  zap trash: [
    "~/Library/Application Support/SoulseekProto",
    "~/Library/Preferences/com.cprieto.SoulseekProto.plist",
  ]
end
