class Boxcrane < Formula
  desc "Native Linux VMs and workspaces on Apple silicon, written in Blood"
  homepage "https://znz-systems.github.io/boxcrane"
  url "https://github.com/ZNZ-systems/boxcrane/releases/download/v0.10.0/boxcrane-darwin-arm64.tar.gz"
  sha256 "b326f9259a6d1ac2a9b3a2254c5e05e1494ce2f61b81494e3c2e31de2d785003"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos
  depends_on "zstd"

  def install
    libexec.install "boxcrane", "bx", "boxcrane-vm", "libboxcrane.dylib", "ramdisk", "ubuntu-start", "skills"
    bin.install_symlink libexec/"boxcrane"
    bin.install_symlink libexec/"bx"
  end

  def caveats
    <<~EOS
      Initialize Ubuntu workspaces, ~/.ssh/config.d/boxcrane (Host bx-*), and agent skills:
        bx init
        bx start dev
        bx shell dev

      To preview the dashboard without booting a VM:
        boxcrane --demo
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/boxcrane --version")
    assert_match "boxcrane for agents", shell_output("#{bin}/boxcrane guide")
    assert_match "start NAME", shell_output("#{bin}/boxcrane machine --help")
    assert_match "init [OPTIONS]", shell_output("#{bin}/bx --help")
  end
end
