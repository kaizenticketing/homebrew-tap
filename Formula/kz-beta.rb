# written by ticketing's kz release workflow - do not edit by hand
class KzBeta < Formula
  desc "Command line for the Kaizen Ticketing management API"
  homepage "https://github.com/kaizenticketing/homebrew-tap"
  url "https://artifactregistry.googleapis.com/download/v1/projects/ticketing-shared/locations/europe-west2/repositories/binaries-public/files/kz-beta:59.0.0-beta.408:kz-59.0.0-beta.408-osx-arm64.tar.gz:download?alt=media&file=kz-59.0.0-beta.408-osx-arm64.tar.gz"
  version "59.0.0-beta.408"
  sha256 "57f0c406647bed93d17b429b8930c2a6c1cadd807d5bc5b4298e899642429d81"

  depends_on arch: :arm64
  depends_on :macos

  conflicts_with "kaizenticketing/tap/kz", because: "both install a kz binary"

  def install
    bin.install "kz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kz --version")
  end
end
