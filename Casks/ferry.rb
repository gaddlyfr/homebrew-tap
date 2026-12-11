cask "ferry" do
  version "1.9.1"
  sha256 "4f68dee011b740f5b8a95f3b83ca91cdc3faa08c256ed9dd8f6bd3f5c199bdc2"

  url "https://github.com/gaddlyfr/Ferry/releases/download/v#{version}/Ferry-#{version}.zip"
  name "Ferry"
  desc "Pliki i schowek między Makiem a Windowsem w sieci lokalnej"
  homepage "https://github.com/gaddlyfr/Ferry"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Ferry.app"

  # Aplikacja jest podpisana ad hoc (bez notaryzacji) — zdejmujemy kwarantannę, żeby macOS jej nie blokował.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Ferry.app"], must_succeed: false
  end

  zap trash: "~/Library/Preferences/com.local.ferry.plist"
end
