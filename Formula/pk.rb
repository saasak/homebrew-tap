class Pk < Formula
  desc "Manage Perseus Kluster identity and ingress on uncloud"
  homepage "https://github.com/saasak/perseus"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/saasak/perseus/releases/download/v0.1.0/pk_0.1.0_darwin_arm64.tar.gz"
      sha256 "dd2be2fcd34d14ced2e2f6a3f03f3baeaf008bd85a2deab0938bc779d56cf5d6"
    end

    on_intel do
      url "https://github.com/saasak/perseus/releases/download/v0.1.0/pk_0.1.0_darwin_amd64.tar.gz"
      sha256 "6413f32099caf0de095927ae04a3974076c423562452e7295aae535f97ccc5fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saasak/perseus/releases/download/v0.1.0/pk_0.1.0_linux_arm64.tar.gz"
      sha256 "d7f5e4ca2e0f6c66150bca1bbc488aced40783ba523eaccdfc52e26d4ed6bdc0"
    end

    on_intel do
      url "https://github.com/saasak/perseus/releases/download/v0.1.0/pk_0.1.0_linux_amd64.tar.gz"
      sha256 "5d52b13bb629ddf5fff8ffe3fdc225a3c76ae623d071586128a39efeb3339a87"
    end
  end

  def install
    bin.install "pk"
  end

  test do
    assert_equal "pk v#{version}", shell_output("#{bin}/pk --version").strip
  end
end
