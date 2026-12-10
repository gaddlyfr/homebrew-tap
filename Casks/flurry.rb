cask "flurry" do
  version "1.4.6"
  sha256 "2ebefa3be0736ea671d14e0c6bc5df450187a16e7942a1f5234986b549e20608"

  url "https://github.com/gaddlyfr/Flurry/releases/download/v#{version}/Flurry-#{version}.zip"
  name "Flurry"
  desc "Pogoda z Twojego miasta jako śnieg i deszcz na ekranie"
  homepage "https://github.com/gaddlyfr/Flurry"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Flurry.app"

  # Aplikacja jest podpisana ad hoc (bez notaryzacji) — zdejmujemy kwarantannę, żeby macOS jej nie blokował.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Flurry.app"], must_succeed: false
  end

  zap trash: "~/Library/Preferences/com.local.flurry.plist"
end
