cask "lumen" do
  version "1.3.1"
  sha256 "1202a191fd8fd59a937f754914ba8e6967a53438889b2cac7fb62af4cf0f60f5"

  url "https://github.com/gaddlyfr/Lumen/releases/download/v#{version}/Lumen-#{version}.zip"
  name "Lumen"
  desc "Żywa, animowana tapeta i wygaszacz ekranu"
  homepage "https://github.com/gaddlyfr/Lumen"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Lumen.app"

  # Aplikacja jest podpisana ad hoc (bez notaryzacji) — zdejmujemy kwarantannę, żeby macOS jej nie blokował.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Lumen.app"], must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Lumen",
    "~/Library/Preferences/com.local.lumen.plist",
    "~/Library/Screen Savers/Lumen.saver",
  ]
end
