cask "sift" do
  version "1.4.0"
  sha256 "f10ad0f03320d0e8cb53ae0ff4640cfc1ad80c80ad7fc5f88ebd2ec4b44d40b0"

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
