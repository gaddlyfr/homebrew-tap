cask "orbit" do
  version "1.0.6"
  sha256 "33d5f4d6b605e63c5105ecb0954defc6ce23e703c0cfd58ee19d02222b0e418f"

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
