#!/bin/sh
# Points the formula at the latest ghostsweep release.
set -eu
repo=https://github.com/m-kokhanskyi/ghostsweep
formula=Formula/ghostsweep.rb
latest=$(curl -fsSL -o /dev/null -w '%{url_effective}' "$repo/releases/latest")
new=${latest##*/v}
echo "$new" | grep -Eq '^[0-9]+\.[0-9]+\.[0-9]+$' || { echo "unexpected release: $latest" >&2; exit 1; }
sums=$(curl -fsSL "$repo/releases/download/v$new/SHA256SUMS")
SUMS=$sums NEW=$new perl -0pi -e '
  my %sum = map { my ($s, $f) = split; $f =~ s/^\*//; ($f => $s) } split /\n/, $ENV{SUMS};
  s{download/v[^/]+/([^"]+)"(\s+)sha256 "[^"]+"}{
    my ($f, $gap) = ($1, $2);
    ($sum{$f} // "") =~ /^[0-9a-f]{64}$/ or die "no checksum for $f\n";
    qq(download/v$ENV{NEW}/$f"${gap}sha256 "$sum{$f}")
  }ge;
' "$formula"
