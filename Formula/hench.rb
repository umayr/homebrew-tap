class Hench < Formula
  desc "Run headless coding agents in the background, with a pane to watch each"
  homepage "https://github.com/umayr/hench"
  url "https://github.com/umayr/hench/archive/refs/tags/v0.7.1.tar.gz"
  sha256 "eb37c62910f773a6e7191062d4321f63afc670576a11d490f15b69ca2ea11165"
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
