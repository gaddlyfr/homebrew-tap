cask "ferry" do
  version "2.3.0"
  sha256 "05dbaec596b765a39eff0191b5d6c97b5d23b9ba8b68fc67b70f93fdeb2e6284"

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
