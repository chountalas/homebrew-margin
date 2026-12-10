cask "margin" do
  version "0.13"
  sha256 :no_check

  url "https://marginbrowser.com/download/Margin-for-Mac.zip"
  name "Margin"
  desc "Fast web browser"
  homepage "https://marginbrowser.com/"

  livecheck do
    url "https://marginbrowser.com/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Margin.app"

  zap trash: [
    "~/Library/Application Scripts/com.connorhountalas.margin",
    "~/Library/Containers/com.connorhountalas.margin",
  ]
end
