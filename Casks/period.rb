cask "period" do
  version "1.4.5"
  sha256 "a846290d04ff07a7c404de2f6f7e948ec86384c3a208aabb5088436747919a11"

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
