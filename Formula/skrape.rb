class Skrape < Formula
  desc "Extract HTML, run DOM actions and replay saved jobs"
  homepage "https://skrape.it/"
  url "https://github.com/skrapeit/skrape.it.git", revision: "d2cc1c973ae6765afb45ffebd040526316f8004f"
  version "0.2.0"
  license "MIT"

  bottle do
    root_url "https://github.com/skrapeit/skrape.it/releases/download/cli-v0.2.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "261ba91a0479a06a92e2e1d3b74c8cf6788124802c43d4dd724ce3cfdd354466"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "584721bef290870f77eed039824788cee67e400a742380db54a698cf87832c96"
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
  end
  on_linux do
    depends_on arch: :x86_64
  end

  def install
    odie "Use a skrape bottle for Apple Silicon (macOS 26+) or Linux x86_64 (glibc). See https://docs.skrape.it/distribution"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skrape --version")
    assert_match "39900", shell_output("#{bin}/skrape extract #{libexec}/shop-b.html --css '#offer' --attr data-eur-cents")
    result = shell_output("#{bin}/skrape extract #{libexec}/shop-b.html --engine dom " \
                          "--recipe #{libexec}/shop-b-recipe.json --plan #{libexec}/shop-b.json --param region=DE")
    assert_match "BLACK-256-X1", result
    assert_match "48900", result
  end
end
