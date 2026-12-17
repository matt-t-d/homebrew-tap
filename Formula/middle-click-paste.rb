class MiddleClickPaste < Formula
  desc "Linux-style select-to-copy and middle-click-to-paste for macOS"
  homepage "https://github.com/matt-t-d/middle-click-paste"
  url "https://github.com/matt-t-d/middle-click-paste/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "e219ab0ae9e7cd6bda6ccd722c070911910b3c569e7bec732e7b3426ee6e404c"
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
