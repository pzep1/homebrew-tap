class Boxcrane < Formula
  desc "Native Linux VMs and workspaces on Apple silicon, written in Blood"
  homepage "https://pzep1.github.io/boxcrane"
  url "https://github.com/pzep1/boxcrane/releases/download/v0.8.0/boxcrane-darwin-arm64.tar.gz"
  sha256 "a536b91958c9e4fe8167c2ab845e4d8b2e3a989772ed91030cba6ce402245525"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos
  depends_on "zstd"

  def install
    libexec.install "boxcrane", "bx", "boxcrane-vm", "ramdisk", "ubuntu-start", "skills"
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
