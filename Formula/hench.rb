class Hench < Formula
  desc "Run headless coding agents in the background, with a pane to watch each"
  homepage "https://github.com/umayr/hench"
  url "https://github.com/umayr/hench/archive/refs/tags/v0.8.0.tar.gz"
  sha256 "0b5ae4051ffa55e90495305984d6216176cfbd117b72759df2e2e2d5f9cc1ba4"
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
