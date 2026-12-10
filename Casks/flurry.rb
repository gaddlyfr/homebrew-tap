cask "flurry" do
  version "1.4.5"
  sha256 "133d5fda44c758a94c96ae12a8e0483ce78ee02a355d07b564de70fc99ac4e28"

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
