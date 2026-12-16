cask "tally" do
  version "1.0.0"
  sha256 "37ad5e01343a401d2369fdf4617fab52e7752ee34c6f96efef9d1e200b2b1d6f"

  url "https://github.com/gaddlyfr/Tally/releases/download/v#{version}/Tally-#{version}.zip"
  name "Tally"
  desc "Statystyki kodu z lokalnych repozytoriów gita"
  homepage "https://github.com/gaddlyfr/Tally"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Tally.app"

  # Aplikacja jest podpisana ad hoc (bez notaryzacji) — zdejmujemy kwarantannę, żeby macOS jej nie blokował.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Tally.app"], must_succeed: false
  end

  zap trash: "~/Library/Preferences/com.local.tally.plist"
end
