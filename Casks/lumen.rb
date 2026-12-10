cask "lumen" do
  version "1.3.0"
  sha256 "d74b225201d02497dc618806b16f729390494f72be67564dec4743003557742e"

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
