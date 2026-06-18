class Murmur < Formula
  desc "Local macOS menu-bar push-to-talk dictation app"
  homepage "https://github.com/nosweattech/murmur"
  url "https://github.com/nosweattech/murmur/releases/download/v0.2.1/Murmur-0.2.1-macos.zip"
  version "0.2.1"
  sha256 "3dcb064ecd16a660002ca8c989e6b39f8c837fd2be24a8bde2bf8a911f9cd687"

  depends_on :macos => :ventura
  depends_on "whisper-cpp"

  def install
    # Homebrew changes into the single top-level directory in archives.
    # Since our archive is a .app bundle, the install buildpath contains
    #  rather than .
    (prefix/"Murmur.app").install "Contents"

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
