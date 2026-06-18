class Murmur < Formula
  desc "Local macOS menu-bar push-to-talk dictation app"
  homepage "https://github.com/nosweattech/murmur"
  url "https://github.com/nosweattech/murmur/releases/download/v0.2.0/Murmur-0.2.0-macos.zip"
  version "0.2.0"
  sha256 "6aa27f88b6b2c7c971ed184a69d5644f74d6d6369e16b5141e9477ac0cec9a9d"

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
