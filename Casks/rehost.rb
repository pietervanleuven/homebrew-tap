# This file is kept up to date by goreleaser (homebrew_casks section in
# github.com/pietervanleuven/rehost); manual edits are overwritten on the
# next release.
cask "rehost" do
  version "0.1.0"

  arch arm: "arm64", intel: "amd64"

  url "https://github.com/pietervanleuven/rehost/releases/download/v#{version}/rehost_#{version}_darwin_#{arch}.tar.gz"
  sha256 arm:   "de49a1aa487c8d61afdbeb108f9fc797ed36bfa6ea4b32d0acb2ced0836e5f88",
         intel: "c9e74ae34d792068e96fbfb0d4743a122dc99808fe70346f7e2fd9a1bb87361a"

  name "rehost"
  desc "Migrate a website between shared hosts over SSH, plan/apply style"
  homepage "https://github.com/pietervanleuven/rehost"

  binary "rehost"

  postflight do
    if system_command("/usr/bin/xattr", args: ["-h"]).exit_status == 0
      system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{staged_path}/rehost"]
    end
  end
end
