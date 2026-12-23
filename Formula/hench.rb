class Hench < Formula
  desc "Run headless coding agents in the background, with a pane to watch each"
  homepage "https://github.com/umayr/hench"
  url "https://github.com/umayr/hench/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "4b5e138940a5737ce271d2d01f7167ed6f394f26d25634f247a4ce4addef3c75"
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
