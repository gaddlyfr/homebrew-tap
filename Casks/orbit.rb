cask "orbit" do
  version "1.0.4"
  sha256 "9fafdf664bb99f9b792a90958c3e542bffd048b5e6beb7fb19aca2750f9677a7"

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
