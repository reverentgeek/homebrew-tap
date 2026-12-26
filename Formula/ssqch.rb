# Written by reverentgeek/sitesquatch's release workflow (scripts/release-files.mjs) for 0.23.2.
class Ssqch < Formula
  desc "Website builder that shows what each edit changed"
  homepage "https://github.com/reverentgeek/sitesquatch"
  url "https://registry.npmjs.org/ssqch/-/ssqch-0.23.2.tgz"
  sha256 "41123addd77a938fd5e95f281b66aba8e7ecf9f21d2e5548789b031b5849b224"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "ssqch #{version}", shell_output("#{bin}/ssqch --version")
    (testpath/"index.md").write "# Fresh tracks\n"
    system bin/"ssqch", "build"
    assert_match "Fresh tracks", (testpath/"_site/index.html").read
  end
end
