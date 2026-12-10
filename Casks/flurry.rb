cask "flurry" do
  version "1.4.2"
  sha256 "f0cc6f081352ac80a0db8f5fe3a212385a9f81f49fcf7104a9078644a796d35b"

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
