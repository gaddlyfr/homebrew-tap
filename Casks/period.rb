cask "period" do
  version "1.4.3"
  sha256 "4c1f32611f0e3f5ed2a19618625bf6cfe518582047b445a5f2e2309280a2fc0f"

  url "https://github.com/gaddlyfr/Period/releases/download/v#{version}/Period-#{version}.zip"
  name "Period"
  desc "Plan lekcji i zastępstwa z Librusa w pasku menu"
  homepage "https://github.com/gaddlyfr/Period"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Period.app"

  # Aplikacja jest podpisana ad hoc (bez notaryzacji) — zdejmujemy kwarantannę, żeby macOS jej nie blokował.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Period.app"], must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Period",
    "~/Library/Logs/Period",
    "~/Library/Preferences/com.local.period.plist",
  ]
end
