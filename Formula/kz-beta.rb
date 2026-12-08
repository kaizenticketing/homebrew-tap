# written by ticketing's kz release workflow - do not edit by hand
class KzBeta < Formula
  desc "Command line for the Kaizen Ticketing management API"
  homepage "https://github.com/kaizenticketing/homebrew-tap"
  url "https://artifactregistry.googleapis.com/download/v1/projects/ticketing-shared/locations/europe-west2/repositories/binaries-public/files/kz-beta:59.0.0-beta.433:kz-59.0.0-beta.433-osx-arm64.tar.gz:download?alt=media&file=kz-59.0.0-beta.433-osx-arm64.tar.gz"
  version "59.0.0-beta.433"
  sha256 "9335e1bb0f83181f10859bc1db150632e6ff7baf013bed2611e2e618206f3efa"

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
