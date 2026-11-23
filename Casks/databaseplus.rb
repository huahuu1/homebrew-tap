cask "databaseplus" do
  version "1.1"
  sha256 "3f51330eb69c66fd33d656e9cfd9a9971578a9cf78dd4db503493112b9e4a466"

  url "https://github.com/huahuu1/DatabasePlus/releases/download/v#{version}/DatabasePlus-#{version}.dmg"
  name "DatabasePlus"
  desc "Native PostgreSQL and MySQL/MariaDB client"
  homepage "https://github.com/huahuu1/DatabasePlus"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "DatabasePlus.app"

  # App chưa notarize: gỡ cờ quarantine để mở được ngay
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/DatabasePlus.app"]
  end

  uninstall quit: "io.github.huahuu1.databaseplus"

  zap trash: [
    "~/Library/Application Support/DatabasePlus",
    "~/Library/Preferences/io.github.huahuu1.databaseplus.plist",
    "~/Library/Saved Application State/io.github.huahuu1.databaseplus.savedState",
  ]
end
