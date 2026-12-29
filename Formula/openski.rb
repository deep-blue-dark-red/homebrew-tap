class Openski < Formula
  desc "Ski simulator built on open terrain data, with five real mountains"
  homepage "https://github.com/deep-blue-dark-red/openski"
  url "https://github.com/deep-blue-dark-red/openski/releases/download/v0.3.0/openski-macos-arm64-0.3.0.tar.xz"
  sha256 "6e7bfcaccacb252932eea24e5b071975e4509feb68fe3220d5b81a27e5b2b31c"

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
