class Boxcrane < Formula
  desc "Terminal app for Apple containers, with Compose and sandboxes for agents"
  homepage "https://pzep1.github.io/boxcrane"
  url "https://github.com/pzep1/boxcrane/releases/download/v0.7.0/boxcrane-darwin-arm64.tar.gz"
  sha256 "b3a3c2f38b4612ee1782520e9c7fd0c75d44cf3c84b8d6d88a134f684f327cce"
  license "MIT"

  head do
    url "https://github.com/pzep1/boxcrane.git", branch: "main"
    depends_on "go" => :build
  end

  depends_on arch: :arm64
  depends_on "container"
  depends_on :macos

  def install
    if build.head?
      system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=HEAD"), "./cmd/boxcrane"
    else
      bin.install "boxcrane"
    end
  end

  def caveats
    <<~EOS
      Start Apple's container services once before the first use:
        container system start

      To look around without them:
        boxcrane --demo
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/boxcrane --version")
    system bin/"boxcrane", "yard", "--demo", "--shot", testpath/"yard.png"
    assert_path_exists testpath/"yard.png"
  end
end
