cask "irkt" do
  version "0.3.22"
  sha256 "dca32e15351b90bf856f0f25968e62a118a25fd876f0b939c37babbe7a355b4f"

  url "https://github.com/prietus/irkt/releases/download/v#{version}/irkt-v#{version}-macos-arm64.zip"
  name "irkt"
  desc "Terminal IRC client with IRCv3, SASL and inline images"
  homepage "https://github.com/prietus/irkt"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64

  binary "release/irkt"

  # config.toml (with your credentials), state.toml, irkt.log, dicts/.
  zap trash: "~/Library/Application Support/irkt"
end
