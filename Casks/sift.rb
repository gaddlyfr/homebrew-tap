cask "sift" do
  version "1.3.1"
  sha256 "993cc8280effbb8119271b02fd0d72ba461ec4cfa11a098af696be681bbef586"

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
