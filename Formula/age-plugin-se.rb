class AgePluginSe < Formula
  desc "Age plugin for Apple Secure Enclave, with application-password unlock agent"
  homepage "https://github.com/elohmeier/age-plugin-se"
  url "https://github.com/elohmeier/age-plugin-se.git",
      tag:      "v0.3.0-agent.1",
      revision: "1d382f7b7cc59cb9593a49e49d8a33a62013e3a6"
  version "0.3.0-agent.1"
  license "MIT"
  head "https://github.com/elohmeier/age-plugin-se.git", branch: "agent"

  depends_on xcode: ["26.0", :build]
  depends_on "age" => :test
  depends_on macos: :tahoe

  conflicts_with "age-plugin-se", because: "both install `age-plugin-se`"

  def install
    system "make", "PREFIX=#{prefix}", "RELEASE=1", "all"
    system "make", "PREFIX=#{prefix}", "RELEASE=1", "install"
  end

  test do
    (testpath/"secret.txt").write "My secret"
    system "age", "--encrypt",
           "-r", "age1se1qgg72x2qfk9wg3wh0qg9u0v7l5dkq4jx69fv80p6wdus3ftg6flwg5dz2dp",
           "-o", "secret.txt.age", "secret.txt"
    assert_path_exists testpath/"secret.txt.age"

    assert_match "v0.3.0", shell_output("#{bin}/age-plugin-se --version")
  end
end
