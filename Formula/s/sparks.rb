class Sparks < Formula
  desc "Capture ideas, tasks, and nested thoughts from the terminal"
  homepage "https://github.com/JuanCarlosAcostaPeraba/sparks-cli"
  url "https://github.com/JuanCarlosAcostaPeraba/sparks-cli/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "7250e0be3bb77f399fedc2fdec00e7dee5131d32730581f4359ef2120241e9df"
  license "MIT"
  head "https://github.com/JuanCarlosAcostaPeraba/sparks-cli.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = %W[
      -s -w
      -X github.com/JuanCarlosAcostaPeraba/sparks-cli/cmd.version=#{version}
    ]
    system "go", "build", *std_go_args(ldflags:), "."
  end

  test do
    db = testpath/"sparks.db"
    system bin/"sparks", "--db", db, "add", "Homebrew test"
    assert_match "Homebrew test", shell_output("#{bin}/sparks --db #{db} list")
    assert_match version.to_s, shell_output("#{bin}/sparks version")
  end
end
