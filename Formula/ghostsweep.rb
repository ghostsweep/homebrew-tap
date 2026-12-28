class Ghostsweep < Formula
  desc "Cleans up what dead AI coding sessions leave running"
  homepage "https://github.com/m-kokhanskyi/ghostsweep"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/m-kokhanskyi/ghostsweep/releases/download/v0.3.0/ghostsweep-aarch64-apple-darwin.tar.gz"
      sha256 "576225656ed8e62db18c9507a70166afa26196dfd620cbbeb9de703bf957c200"
    end
    on_intel do
      url "https://github.com/m-kokhanskyi/ghostsweep/releases/download/v0.3.0/ghostsweep-x86_64-apple-darwin.tar.gz"
      sha256 "ba18abf2ccc7e78b00d370b632ce6692a626337f4b7adb775731ace45681fcf0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/m-kokhanskyi/ghostsweep/releases/download/v0.3.0/ghostsweep-aarch64-unknown-linux-musl.tar.gz"
      sha256 "24c24cb79e37565b88bfc9dae1ea6be1fe7cde6cf7f21090518b22c0c26e28ab"
    end
    on_intel do
      url "https://github.com/m-kokhanskyi/ghostsweep/releases/download/v0.3.0/ghostsweep-x86_64-unknown-linux-musl.tar.gz"
      sha256 "17505de4a3862886ebe8aff0ce75652c6fa3bc6cfab1f363909e503ac95d0eb2"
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
