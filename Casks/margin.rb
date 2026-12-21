# frozen_string_literal: true

cask "margin" do
  version "0.16"
  sha256 :no_check

  url "https://marginbrowser.com/download/Margin-for-Mac.zip"
  name "Margin"
  desc "Web browser"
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
    "~/Library/Application Scripts/com.connorhountalas.margin.Ask",
    "~/Library/Caches/CloudKit/com.connorhountalas.margin",
    "~/Library/Containers/com.connorhountalas.margin",
    "~/Library/Containers/com.connorhountalas.margin.Ask",
  ]
end
