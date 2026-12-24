# typed: false
# frozen_string_literal: true

class Venky < Formula
  desc "Lightweight coding agent workspace"
  homepage "https://github.com/vv3607527-creator/venky-code"
  version "0.3.53"
  # Custom MIT-based PandaCode License (requires attribution to PandaCode).
  license :cannot_represent

  depends_on :linux

  livecheck do
    url "https://github.com/vv3607527-creator/venky-code/releases/latest"
    strategy :github_latest
  end

  on_intel do
    url "https://github.com/vv3607527-creator/venky-code/releases/download/v#{version}/VENKY-Linux-x86_64.AppImage"
    # Placeholder until the first release publishes; replaced by .github/workflows/update.yml.
    sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  end

  on_arm do
    url "https://github.com/vv3607527-creator/venky-code/releases/download/v#{version}/VENKY-Linux-aarch64.AppImage"
    # Placeholder until the first release publishes; replaced by .github/workflows/update.yml.
    sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    appimage = Hardware::CPU.arm? ? "VENKY-Linux-aarch64.AppImage" : "VENKY-Linux-x86_64.AppImage"
    bin.install appimage => "venky"
  end

  def caveats
    <<~EOS
      VENKY Code is distributed as an AppImage, which requires FUSE 2 (libfuse2) on some Linux distributions.
      If FUSE is unavailable, run with:
        APPIMAGE_EXTRACT_AND_RUN=1 venky
    EOS
  end

  test do
    assert_path_exists bin/"venky"
    assert_predicate bin/"venky", :executable?
  end
end
