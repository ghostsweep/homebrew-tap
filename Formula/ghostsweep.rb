class Ghostsweep < Formula
  desc "Cleans up what dead AI coding sessions leave running"
  homepage "https://github.com/m-kokhanskyi/ghostsweep"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/m-kokhanskyi/ghostsweep/releases/download/v0.1.1/ghostsweep-aarch64-apple-darwin.tar.gz"
      sha256 "57735083f69365376153cfb7512c890382dee2eabab1d3a70aad86ee26a7657e"
    end
    on_intel do
      url "https://github.com/m-kokhanskyi/ghostsweep/releases/download/v0.1.1/ghostsweep-x86_64-apple-darwin.tar.gz"
      sha256 "0aa5802e28399f93aa46069b96202b9c81eb2a74057402794ed5c62700fc94de"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/m-kokhanskyi/ghostsweep/releases/download/v0.1.1/ghostsweep-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1984a619ef83f7845bb2c6b5c596f80d76a22043b4213af1df51b8332f75f575"
    end
    on_intel do
      url "https://github.com/m-kokhanskyi/ghostsweep/releases/download/v0.1.1/ghostsweep-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c87d50b0b346817bdd7557f2f48a897a736ff04f286b065ad835873917466662"
    end
  end

  def install
    bin.install "ghostsweep"
  end

  def caveats
    <<~EOS
      Nothing is cleaned yet. See what would be cleaned:
        ghostsweep status
      Turn cleaning on, with a pass every 15 minutes:
        ghostsweep install
      Before `brew uninstall ghostsweep`, remove the timer:
        ghostsweep uninstall

      It sends error reports and usage numbers, never paths or names.
      To stop that, set `telemetry = false` in ~/.config/ghostsweep/config.toml
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ghostsweep --version")
  end
end
