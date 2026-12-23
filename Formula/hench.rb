class Hench < Formula
  desc "Run headless coding agents in the background, with a pane to watch each"
  homepage "https://github.com/umayr/hench"
  url "https://github.com/umayr/hench/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "0399ccf870255bf0fd54e2df0b225f1220e06e4e11cc09c688ff4f7fc991fb75"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}")
  end

  def caveats
    <<~EOS
      Two keys in hench use other programs, which are optional:
        search transcripts:      brew install fzf
        open a worker's folder:  brew install lazygit (or tig)
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hench --version")
    assert_match "worker", shell_output("#{bin}/hench skill")
  end
end
