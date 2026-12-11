cask "ferry" do
  version "1.7.0"
  sha256 "e539b504e3ec2f310928defafaf395593b19dc4d56b981a3b488c153662966fd"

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
