class MiddleClickPaste < Formula
  desc "Linux-style select-to-copy and middle-click-to-paste for macOS"
  homepage "https://github.com/matt-t-d/middle-click-paste"
  url "https://github.com/matt-t-d/middle-click-paste/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "285f69e8a7636ccea2493338c12c2e681997e8a136e4377a79fe366c2042fc1b"
  license "MIT"
  head "https://github.com/matt-t-d/middle-click-paste.git", branch: "main"

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args
  end

  def caveats
    <<~EOS
      To start it now and at every login:
        #{opt_bin}/middle-click-paste install

      It copies itself to ~/.local/bin and runs from a LaunchAgent; grant that
      copy Accessibility permission when macOS asks. Run the same command after
      `brew upgrade` to pick up the new version (use the full path: the copy in
      ~/.local/bin may come first on your PATH).
    EOS
  end

  test do
    assert_match "install", shell_output("#{bin}/middle-click-paste --help 2>&1")
  end
end
