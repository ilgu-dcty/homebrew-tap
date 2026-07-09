# Homebrew formula for dct-secure-gw. Auto-updated on each release by the
# `brew` job in ilgu-dcty/DNax-SecureGateway-systems/.github/workflows/release.yml.
# Installs the prebuilt release binary (no build-from-source needed).
class DctSecureGw < Formula
  disable! date: "2026-07-08", because: "source repo private; binaries not yet hosted publicly"
  desc "Team secrets wallet + agent policy gateway (keyless LLM keys via a local proxy)"
  homepage "https://github.com/ilgu-dcty/DNax-SecureGateway-systems"
  version "0.2.0"

  BASE = "https://github.com/ilgu-dcty/DNax-SecureGateway-systems/releases/download/v#{version}".freeze

  on_macos do
    on_arm do
      url "#{BASE}/dct-secure-gw-v#{version}-darwin-arm64"
      sha256 "724cfd69bd84dc670d5e19fbfc2b43447d41c9752aa5b86ca8a0c603db51b081"
    end
    on_intel do
      url "#{BASE}/dct-secure-gw-v#{version}-darwin-amd64"
      sha256 "f4179af756c6c068ababc71de186bb963da8ccc5b6076ee8856d81976e46dd76"
    end
  end

  on_linux do
    on_arm do
      url "#{BASE}/dct-secure-gw-v#{version}-linux-arm64"
      sha256 "44f8cfaa2d1385b8cf6b4cc5deb95d1ed16258ea5d43001ef1699c1a01393b76"
    end
    on_intel do
      url "#{BASE}/dct-secure-gw-v#{version}-linux-amd64"
      sha256 "c66a038ccf3bd02de9a039d291221b1852c57b6314d64b433c16082c4882c524"
    end
  end

  def install
    # The release asset is a bare binary named per-platform; install it as the
    # plain command so `dct-secure-gw` lands on PATH with no quarantine step.
    bin.install Dir["dct-secure-gw-*"].first => "dct-secure-gw"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dct-secure-gw version")
  end
end
