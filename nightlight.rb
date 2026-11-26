# typed: strict
# frozen_string_literal: true

# Formula for nightlight, a CLI for macOS Night Shift configuration.
class Nightlight < Formula
  version "1.2.0"
  sha256 "343677ec83f380eb4ad1197b86f2e973e95438041cd32be7dc2c241875aad20b"

  url "https://github.com/smudge/nightlight/releases/download/v#{version}/nightlight-v#{version}-aarch64-apple-darwin.tar.gz"
  name "nightlight"
  desc "CLI for configuring 'Night Shift' on macOS"
  homepage "https://github.com/smudge/nightlight"

  depends_on arch: :arm64
  depends_on macos: :big_sur

  def install
    bin.install "nightlight"
  end

  test do
    system "#{bin}/nightlight", "--help"
  end
end
