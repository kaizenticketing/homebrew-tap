# written by ticketing's kz release workflow - do not edit by hand
class KzBeta < Formula
  desc "Command line for the Kaizen Ticketing management API"
  homepage "https://github.com/kaizenticketing/homebrew-tap"
  url "https://artifactregistry.googleapis.com/download/v1/projects/ticketing-shared/locations/europe-west2/repositories/binaries-public/files/kz-beta:59.0.0-beta.429:kz-59.0.0-beta.429-osx-arm64.tar.gz:download?alt=media&file=kz-59.0.0-beta.429-osx-arm64.tar.gz"
  version "59.0.0-beta.429"
  sha256 "1f268b8fe08b4e86453363445ca7f8d80e7339526b36774116e5542e1b399859"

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
