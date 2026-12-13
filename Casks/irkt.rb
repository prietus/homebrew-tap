cask "irkt" do
  version "0.3.23"
  sha256 "994420164749468dffca34b1b9540efbf1a181f403a5fac1d3e955d6ce0ffd22"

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
