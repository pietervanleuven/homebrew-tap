# typed: false
# frozen_string_literal: true

# This file is kept up to date by goreleaser (brews section in
# github.com/pietervanleuven/rehost); manual edits are overwritten on the
# next release.
class Rehost < Formula
  desc "Migrate a website between shared hosts over SSH, plan/apply style"
  homepage "https://github.com/pietervanleuven/rehost"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pietervanleuven/rehost/releases/download/v0.1.0/rehost_0.1.0_darwin_arm64.tar.gz"
      sha256 "de49a1aa487c8d61afdbeb108f9fc797ed36bfa6ea4b32d0acb2ced0836e5f88"
    else
      url "https://github.com/pietervanleuven/rehost/releases/download/v0.1.0/rehost_0.1.0_darwin_amd64.tar.gz"
      sha256 "c9e74ae34d792068e96fbfb0d4743a122dc99808fe70346f7e2fd9a1bb87361a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/pietervanleuven/rehost/releases/download/v0.1.0/rehost_0.1.0_linux_arm64.tar.gz"
      sha256 "a25962c9f0a6e463255aafcf99003b570c039878537a7b2aba2b00c423a87a10"
    else
      url "https://github.com/pietervanleuven/rehost/releases/download/v0.1.0/rehost_0.1.0_linux_amd64.tar.gz"
      sha256 "00dae359be8de4c7a6c3024a28045efa6b8229a3bdcc872e6b8261da5ee28617"
    end
  end

  def install
    bin.install "rehost"
  end

  test do
    assert_match "rehost #{version}", shell_output("#{bin}/rehost version")
  end
end
