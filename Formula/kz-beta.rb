# written by ticketing's kz release workflow - do not edit by hand
class KzBeta < Formula
  desc "Command line for the Kaizen Ticketing management API"
  homepage "https://github.com/kaizenticketing/homebrew-tap"
  url "https://artifactregistry.googleapis.com/download/v1/projects/ticketing-shared/locations/europe-west2/repositories/binaries-public/files/kz-beta:59.0.0-beta.427:kz-59.0.0-beta.427-osx-arm64.tar.gz:download?alt=media&file=kz-59.0.0-beta.427-osx-arm64.tar.gz"
  version "59.0.0-beta.427"
  sha256 "9c5b65e25ae14d996c4bfbcf1119e285de8911526f1b3864016ef29787a753b5"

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
