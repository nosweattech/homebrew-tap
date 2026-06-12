class Murmur < Formula
  desc "Local macOS menu-bar push-to-talk dictation app"
  homepage "https://github.com/nosweattech/murmur"
  url "https://github.com/nosweattech/murmur/releases/download/v0.1.1-pre/Murmur-0.1.1-pre-macos.zip"
  version "0.1.1-pre"
  sha256 "2153e2952843170401342f4281a508ef4d88f4df687799c31eb00c30bcfefc3a"

  depends_on :macos => :ventura
  depends_on "whisper-cpp"

  def install
    prefix.install "Murmur.app"

    (bin/"murmur").write <<~EOS
      #!/bin/bash
      exec open "#{opt_prefix}/Murmur.app" --args "$@"
    EOS
  end

  def caveats
    <<~EOS
      Murmur was installed to:
        #{opt_prefix}/Murmur.app

      Start it from the terminal with:
        murmur

      On first run, macOS may ask for Microphone, Accessibility, and Input Monitoring permissions.
    EOS
  end
end
