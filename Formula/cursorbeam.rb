class Cursorbeam < Formula
  desc "Turn your iPhone into a wireless Mac trackpad"
  homepage "https://www.trivinit.com/cursorbeam"
  version "1.0.1"

  on_macos do
    url "https://github.com/trivinitintelligence/cursorbeam-releases/releases/download/v1.0.1/cursorbeam-macos.zip"
    sha256 "6b82c5745ff977df65d634d7ef15c002d11c46614ac9078cc07bfc3cb0b1345b"
  end

  def install
    bin.install "cursorbeam"
  end

  def caveats
    <<~EOS
      CursorBeam needs Accessibility access to control your cursor.

      On first launch it will prompt you automatically. If you missed it:
        System Settings → Privacy & Security → Accessibility
        → enable the toggle next to cursorbeam

      Your Mac's IP address is shown in the terminal when CursorBeam starts.
      Enter it in the CursorBeam iPhone app to connect.
    EOS
  end

  test do
    assert_predicate bin/"cursorbeam", :executable?
  end
end
