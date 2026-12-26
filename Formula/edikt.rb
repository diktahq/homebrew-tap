class Edikt < Formula
  desc "Governance layer for agentic engineering"
  homepage "https://github.com/diktahq/edikt"
  license "Elastic-2.0"
  version "1.0.1"
  on_macos do
    on_arm do
      url "https://github.com/diktahq/edikt/releases/download/v1.0.1/edikt-v1.0.1-darwin-arm64.tar.gz"
      sha256 "6867c04ec1ed824c382eb03b882ed5f5b186f950e72202fbba8383b0ea9de1b9"
    end
    on_intel do
      url "https://github.com/diktahq/edikt/releases/download/v1.0.1/edikt-v1.0.1-darwin-amd64.tar.gz"
      sha256 "76cc20dff521660fb974a094bc0e31a324d30bfa91432b9bf006bb1b9bfe8fae"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/diktahq/edikt/releases/download/v1.0.1/edikt-v1.0.1-linux-arm64.tar.gz"
      sha256 "adb3eccd6094c5b87acd4f0e082a8971a80ef259c4b5a30078dc6092e35a2a6f"
    end
    on_intel do
      url "https://github.com/diktahq/edikt/releases/download/v1.0.1/edikt-v1.0.1-linux-amd64.tar.gz"
      sha256 "bd55237f052b05151486bb84b03db1dfc2c42727b3187b260bb31d53e7999ee2"
    end
  end

  def install
    bin.install "bin/edikt"
  end

  def caveats
    "Install the payload with edikt install v1.0.1 and edikt use v1.0.1"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edikt version --binary")
  end
end
