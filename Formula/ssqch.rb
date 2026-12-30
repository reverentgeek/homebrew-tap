# Written by reverentgeek/sitesquatch's release workflow (scripts/release-files.mjs) for 0.24.0.
class Ssqch < Formula
  desc "Website builder that shows what each edit changed"
  homepage "https://github.com/reverentgeek/sitesquatch"
  url "https://registry.npmjs.org/ssqch/-/ssqch-0.24.0.tgz"
  sha256 "35842e7eb90baf3c38699e157c41d93433f505fbe0f24833ff14b45dfacafaed"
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
