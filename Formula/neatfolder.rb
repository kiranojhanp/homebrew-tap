class Neatfolder < Formula
  desc "Organize files into folders by type, name, date or size"
  homepage "https://github.com/kiranojhanp/neatfolder"
  url "https://github.com/kiranojhanp/neatfolder/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "a80803e5ae780743c31f8578e44a4e39407fe07764c8259a1dae4d925dead377"
  license "MIT"
  head "https://github.com/kiranojhanp/neatfolder.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = %W[
      -s -w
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
