class Neatfolder < Formula
  desc "Organize files into folders by type, name, date or size"
  homepage "https://github.com/kiranojhanp/neatfolder"
  url "https://github.com/kiranojhanp/neatfolder/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "f435f943ea7010bf429f82c8cb0f089bc8d240b48c464acdcfe63e0fb6153e44"
  license "MIT"
  head "https://github.com/kiranojhanp/neatfolder.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = %W[
      -X main.version=#{version}
      -X main.commit=homebrew
    ]

    system "go", "build", *std_go_args(ldflags: ldflags), "./cmd/neatfolder"
  end

  test do
    assert_match "neatfolder #{version}", shell_output("#{bin}/neatfolder version")

    (testpath/"messy").mkpath
    (testpath/"messy/photo.png").write "not really a png"
    system bin/"neatfolder", testpath/"messy", "--yes", "--quiet", "--db", testpath/"history.db"
    assert_path_exists testpath/"messy/images/photo.png"
  end
end
