cask "ferry" do
  version "2.3.1"
  sha256 "7c304f878e55fa47e88b53c9d5bf19ffd365f76c92aea57626f1e5d6a478284c"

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
