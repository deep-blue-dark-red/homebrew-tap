class Openski < Formula
  desc "Ski simulator built on open terrain data, with five real mountains"
  homepage "https://github.com/deep-blue-dark-red/openski"
  url "https://github.com/deep-blue-dark-red/openski/releases/download/v0.2.0/openski-macos-arm64-0.2.0.tar.xz"
  sha256 "858b982248afb33cd4c1296d6e50df8f9df6fbefd20a4dc02f380eef9c368707"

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
