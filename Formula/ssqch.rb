# Written by reverentgeek/sitesquatch's release workflow (scripts/release-files.mjs) for 0.24.3.
class Ssqch < Formula
  desc "Website builder that shows what each edit changed"
  homepage "https://github.com/reverentgeek/sitesquatch"
  url "https://registry.npmjs.org/ssqch/-/ssqch-0.24.3.tgz"
  sha256 "16545c72211989fa305c672ac6eb0379ce7f793d0e3b262a958daea684f8d9d5"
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
