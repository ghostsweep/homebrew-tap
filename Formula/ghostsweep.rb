class Ghostsweep < Formula
  desc "Cleans up what dead AI coding sessions leave running"
  homepage "https://github.com/m-kokhanskyi/ghostsweep"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/m-kokhanskyi/ghostsweep/releases/download/v0.2.0/ghostsweep-aarch64-apple-darwin.tar.gz"
      sha256 "33687768388c24802c068c409193b42cc106d590047397e1cdbb2c7d0c94d744"
    end
    on_intel do
      url "https://github.com/m-kokhanskyi/ghostsweep/releases/download/v0.2.0/ghostsweep-x86_64-apple-darwin.tar.gz"
      sha256 "36188b69ea64b87ab923130954407dafdda7ffbeabff4786f87d3f13e0aff37f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/m-kokhanskyi/ghostsweep/releases/download/v0.2.0/ghostsweep-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fe24b51a9c3a7d82b3cfd16f3b5d32a8a45e62aa77d9541d25121e4dd6b9a9e3"
    end
    on_intel do
      url "https://github.com/m-kokhanskyi/ghostsweep/releases/download/v0.2.0/ghostsweep-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b72f73094d8fd374f97c11d40f3cd79aefb2aa35ff8872e362efa11be7593673"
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
