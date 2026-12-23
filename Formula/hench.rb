class Hench < Formula
  desc "Run headless coding agents in the background, with a pane to watch each"
  homepage "https://github.com/umayr/hench"
  url "https://github.com/umayr/hench/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "dcbee238dc889eddab77aeafcc5f456f0fd8df319dbd6d63476150d2c397f652"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hench --version")
    assert_match "worker", shell_output("#{bin}/hench skill")
  end
end
