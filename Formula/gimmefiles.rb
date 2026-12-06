class Gimmefiles < Formula
  desc "Send files straight from one device to another through a link"
  homepage "https://gimmefiles.web.app/"
  # The checksum list of the release pins the archive below.
  url "https://github.com/dmitriibjsdev-cloud/gimmefiles-dist/releases/download/v0.1.0/SHA256SUMS"
  sha256 "66527992ba95bec6484275fc6455b11399f5b07f90b1c418261317658e5148f6"

  depends_on macos: :sonoma

  resource "app" do
    url "https://github.com/dmitriibjsdev-cloud/gimmefiles-dist/releases/download/v0.1.0/GimmeFiles-0.1.0-macos-universal.zip"
    sha256 "6faff52c5299d1514d9ae0ba8ad929b2c5c137bbf36ce9086e076848607bb03a"
  end

  def install
    resource("app").stage { (prefix/"Gimme Files.app").install Dir["*"] }

    (bin/"gimmefiles").write <<~SH
      #!/bin/sh
      exec open "#{opt_prefix}/Gimme Files.app" --args "$@"
    SH
    chmod 0755, bin/"gimmefiles"
  end

  def caveats
    <<~EOS
      The app is installed at:
        #{opt_prefix}/Gimme Files.app

      Run `gimmefiles` to start the app.

      To see the app in Launchpad and Spotlight, put a link in ~/Applications:
        mkdir -p ~/Applications
        ln -sfn "#{opt_prefix}/Gimme Files.app" ~/Applications/"Gimme Files.app"

      The build is ad-hoc signed and not notarized. Homebrew does not set the
      quarantine flag, so Gatekeeper shows no prompt.
    EOS
  end

  test do
    assert_predicate prefix/"Gimme Files.app/Contents/MacOS", :directory?
  end
end
