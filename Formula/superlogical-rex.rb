class SuperlogicalRex < Formula
  desc "Terminal multiplexer and personal server"
  homepage "https://www.superlogical.com/rex"
  arch = on_arch_conditional(arm: "arm64", intel: "amd64")
  url "https://blob.superlogical.com/download/rex/stable/fd6318a2a8b1aeb29f554dc25d55aaaa8febbdb0/rex-linux-#{arch}.tar.gz"
  version "1.0.1"
  sha256 on_arch_conditional(
    arm:   "8668f9a895c444e18c6df83094e290cdb920c5ae7cbc92eb4d3e12fc10d05cea",
    intel: "5edbd023e837b88cc376b547ac0c8408091930ba61cb941e5b429da1e22a19ac",
  )
  license :cannot_represent

  livecheck do
    url "https://blob.superlogical.com/api/releases/rex/stable"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on :linux

  conflicts_with "rex", because: "both install a `rex` executable"

  def install
    bin.install "rex"
  end

  def caveats
    <<~EOS
      Run `rex server start` as your user to start a personal server.
    EOS
  end

  test do
    assert_match "rex #{version}\n", shell_output("#{bin}/rex version")
    assert_match "Run a foreground server", shell_output("#{bin}/rex server --help")
  end
end
