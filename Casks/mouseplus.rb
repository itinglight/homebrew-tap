cask "mouseplus" do
  version "0.0.9"
  sha256 "f86104e4e4f271d5d16c893455707287b55d8ee94acbfefecaed23c0636ffb22"

  url "https://github.com/itinglight/app-releases/releases/download/mouseplus-v#{version}/MousePlus-#{version}.dmg"
  name "MousePlus"
  desc "Mouse customization and Fingertype integration for macOS"
  homepage "https://github.com/itinglight/app-releases"

  livecheck do
    url :url
    regex(/^mouseplus-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "MousePlus.app"

  caveats <<~EOS
    MousePlus requires macOS 14 or later. This release uses Apple Development
    signing and is not notarized. Gatekeeper may prevent it from opening.
    Do not disable macOS security protections. See the official release notes.
  EOS
end
