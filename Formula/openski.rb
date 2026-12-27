class Openski < Formula
  desc "Ski simulator built on open terrain data, with three real mountains"
  homepage "https://github.com/deep-blue-dark-red/openski"
  url "https://github.com/deep-blue-dark-red/openski/releases/download/v0.1.0/openski-macos-arm64-0.1.0.tar.xz"
  sha256 "80abd43baaddce681a761eb8083bc048c02fe5cda41c407cb7f96c130fc8f61e"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    prefix.install "OpenSki.app"
    # not a link, or macOS would not see the app around the program
    bin.write_exec_script prefix/"OpenSki.app/Contents/MacOS/openski"
  end

  def caveats
    <<~EOS
      Start it with `openski`. To have it in the Applications folder as well:
        ln -sfn #{opt_prefix}/OpenSki.app /Applications/OpenSki.app
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/openski --version")
    assert_match "Whistler Blackcomb", shell_output("#{bin}/openski --mountains")
  end
end
