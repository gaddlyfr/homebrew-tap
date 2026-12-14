cask "orbit" do
  version "1.1.0"
  sha256 "c70bccd7b325903fae0baf9f3ae97f3068706f61892a76fb771c46cbe47b9745"

  url "https://github.com/gaddlyfr/Orbit/releases/download/v#{version}/Orbit-#{version}.zip"
  name "Orbit"
  desc "Hub moich aplikacji na Maca w pasku menu"
  homepage "https://github.com/gaddlyfr/Orbit"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Orbit.app"

  # Aplikacja jest podpisana ad hoc (bez notaryzacji) — zdejmujemy kwarantannę, żeby macOS jej nie blokował.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Orbit.app"], must_succeed: false
  end

  zap trash: "~/Library/Preferences/com.local.orbit.plist"
end
