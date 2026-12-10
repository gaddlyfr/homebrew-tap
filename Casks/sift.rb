cask "sift" do
  version "1.2.0"
  sha256 "a811e4cb7d58bcbae413a652fa5bea5ae7fe05e40ffc5ed49831f3ad3ca43c8f"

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
