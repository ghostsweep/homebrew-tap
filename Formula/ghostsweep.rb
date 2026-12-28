class Ghostsweep < Formula
  desc "Cleans up what dead AI coding sessions leave running"
  homepage "https://github.com/m-kokhanskyi/ghostsweep"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/m-kokhanskyi/ghostsweep/releases/download/v0.3.1/ghostsweep-aarch64-apple-darwin.tar.gz"
      sha256 "d74c652c672dd2a5d5c67bbab1e7271ed727229638c4b96b7608e3b9accf8bbc"
    end
    on_intel do
      url "https://github.com/m-kokhanskyi/ghostsweep/releases/download/v0.3.1/ghostsweep-x86_64-apple-darwin.tar.gz"
      sha256 "03fe665a323ac0206b6028393a43dab1b99ad4665d3b7854978b9e872d5bc3a1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/m-kokhanskyi/ghostsweep/releases/download/v0.3.1/ghostsweep-aarch64-unknown-linux-musl.tar.gz"
      sha256 "826e6e84b31c0e36548cbd41295a52be7abd30386d7b393116b43a066b7a650e"
    end
    on_intel do
      url "https://github.com/m-kokhanskyi/ghostsweep/releases/download/v0.3.1/ghostsweep-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2d2300725790f54c49df2ee20c13657aec3eae1ad9b2e810a949648a7bcaf223"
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
