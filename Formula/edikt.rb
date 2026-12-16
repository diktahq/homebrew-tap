class Edikt < Formula
  desc "Governance layer for agentic engineering"
  homepage "https://github.com/diktahq/edikt"
  license "Elastic-2.0"
  version "1.0.0"
  on_macos do
    on_arm do
      url "https://github.com/diktahq/edikt/releases/download/v1.0.0/edikt-v1.0.0-darwin-arm64.tar.gz"
      sha256 "58bcccb410f9a4e9eb2914df56ddeaa936503b9d599910961627af7024cbbe12"
    end
    on_intel do
      url "https://github.com/diktahq/edikt/releases/download/v1.0.0/edikt-v1.0.0-darwin-amd64.tar.gz"
      sha256 "ad979fdb5dbc0a7264c65fa376a21dd504ad4b2f21dcf3cf840dfcb328ee7520"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/diktahq/edikt/releases/download/v1.0.0/edikt-v1.0.0-linux-arm64.tar.gz"
      sha256 "e2dae9e4507d2c2b52ebdcfedee65db4f5e5b3d31e805ad99d7aa0961c1ebe1b"
    end
    on_intel do
      url "https://github.com/diktahq/edikt/releases/download/v1.0.0/edikt-v1.0.0-linux-amd64.tar.gz"
      sha256 "5c07c9883a0e908604c37246bb4d2fe1e9c5c1a5d2d64524809afa55a7bec0c3"
    end
  end

  def install
    bin.install "bin/edikt"
  end

  def caveats
    "Install the payload with edikt install v1.0.0 and edikt use v1.0.0"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edikt version --binary")
  end
end
