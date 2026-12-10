cask "sift" do
  version "1.3.2"
  sha256 "4b5d671f7a736d35d45bde622c54f4d5f7824f664383fbaaa2d276b54cee2822"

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
