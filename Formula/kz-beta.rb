# written by ticketing's kz release workflow - do not edit by hand
class KzBeta < Formula
  desc "Command line for the Kaizen Ticketing management API"
  homepage "https://github.com/kaizenticketing/homebrew-tap"
  url "https://artifactregistry.googleapis.com/download/v1/projects/ticketing-shared/locations/europe-west2/repositories/binaries-public/files/kz-beta:59.0.0-beta.403:kz-59.0.0-beta.403-osx-arm64.tar.gz:download?alt=media&file=kz-59.0.0-beta.403-osx-arm64.tar.gz"
  version "59.0.0-beta.403"
  sha256 "413fc0de95de08361a43dd1d14fe5b7c74002fc32fe167a37128dfb75e3ad6d6"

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
