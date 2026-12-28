class Ghostsweep < Formula
  desc "Cleans up what dead AI coding sessions leave running"
  homepage "https://github.com/m-kokhanskyi/ghostsweep"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/m-kokhanskyi/ghostsweep/releases/download/v0.1.0/ghostsweep-aarch64-apple-darwin.tar.gz"
      sha256 "3d288197934c3ac2c393745b5cb36ea04876e6ee84b76971f6c0c36304a187e7"
    end
    on_intel do
      url "https://github.com/m-kokhanskyi/ghostsweep/releases/download/v0.1.0/ghostsweep-x86_64-apple-darwin.tar.gz"
      sha256 "5e0fa426292a1ca95f092a312bc898a2add103159fe8cf733d7a8343f3200b22"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/m-kokhanskyi/ghostsweep/releases/download/v0.1.0/ghostsweep-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ac922bc5d9236b26b1d6e4e28eafc004c3fa870f4aa3178566e703a42ebca66d"
    end
    on_intel do
      url "https://github.com/m-kokhanskyi/ghostsweep/releases/download/v0.1.0/ghostsweep-x86_64-unknown-linux-musl.tar.gz"
      sha256 "214c039c64fc570c7b55ba036300383cc88cfc9843b747ced619f000f6ba749f"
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
