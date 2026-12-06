# written by ticketing's kz release workflow - do not edit by hand
class KzBeta < Formula
  desc "Command line for the Kaizen Ticketing management API"
  homepage "https://github.com/kaizenticketing/homebrew-tap"
  url "https://artifactregistry.googleapis.com/download/v1/projects/ticketing-shared/locations/europe-west2/repositories/binaries-public/files/kz-beta:59.0.0-beta.422:kz-59.0.0-beta.422-osx-arm64.tar.gz:download?alt=media&file=kz-59.0.0-beta.422-osx-arm64.tar.gz"
  version "59.0.0-beta.422"
  sha256 "4e94fb0a4f288a84f3b36db7f68b3343bf891ec8e741a82112195ab9a0a60e00"

  depends_on arch: :arm64
  depends_on :macos

  conflicts_with "kaizenticketing/tap/kz", because: "both install a kz binary"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"kz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kz --version")
  end
end
