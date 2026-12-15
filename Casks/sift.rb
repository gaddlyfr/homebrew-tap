cask "sift" do
  version "1.5.0"
  sha256 "31bdc4d112f8d17cfbeee710c66f01df695b1e27f75f9819b1a8bf6a9d190330"

  url "https://github.com/gaddlyfr/Sift/releases/download/v#{version}/Sift-#{version}.zip"
  name "Sift"
  desc "Optymalizator i sprzątanie Maca jednym kliknięciem"
  homepage "https://github.com/gaddlyfr/Sift"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Sift.app"

  # Aplikacja jest podpisana ad hoc (bez notaryzacji) — zdejmujemy kwarantannę, żeby macOS jej nie blokował.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Sift.app"], must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Sift",
    "~/Library/Preferences/com.local.sift.plist",
  ]
end
