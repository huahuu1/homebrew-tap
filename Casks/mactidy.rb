cask "mactidy" do
  version "1.0.1"
  sha256 "a8b754764e64e10057b63bf8ec257c95a6ba8791a54c8bdd20802f62773081e0"

  url "https://github.com/huahuu1/MacTidy/releases/download/v#{version}/MacTidy-#{version}.dmg"
  name "MacTidy"
  desc "Clean junk, monitor CPU, heat and battery, and hide menu bar icons"
  homepage "https://github.com/huahuu1/MacTidy"

  depends_on macos: :sonoma

  app "MacTidy.app"

  # App chưa notarize: gỡ cờ quarantine để mở được ngay
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/MacTidy.app"],
        writable_paths: ["MacTidy.app"],
        writable_base:  :appdir,
        must_succeed:   false
  end

  uninstall quit: "io.github.huahuu1.mactidy"

  zap trash: [
    "~/Library/Preferences/io.github.huahuu1.mactidy.plist",
    "~/Library/Logs/MacTidy.log",
    "~/Library/Caches/io.github.huahuu1.mactidy",
  ]
end
