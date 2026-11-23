cask "databaseplus" do
  version "1.0"
  sha256 "92a7b22ce5d402f9e16489b29b3522c3ccc2c7af5d922d8fc61b269d904615b6"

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
