cask "flurry" do
  version "1.6.0"
  sha256 "adf699fc259d4fe3743893832e6d49a723032b275504e8d25ff23abe6322225c"

  url "https://github.com/gaddlyfr/Flurry/releases/download/v#{version}/Flurry-#{version}.zip"
  name "Flurry"
  desc "Pogoda z Twojego miasta jako śnieg i deszcz na ekranie"
  homepage "https://github.com/gaddlyfr/Flurry"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Flurry.app"

  # Aplikacja jest podpisana ad hoc (bez notaryzacji) — zdejmujemy kwarantannę, żeby macOS jej nie blokował.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Flurry.app"], must_succeed: false
  end

  zap trash: "~/Library/Preferences/com.local.flurry.plist"
end
