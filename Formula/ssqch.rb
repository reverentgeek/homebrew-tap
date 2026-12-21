# Written by reverentgeek/sitesquatch's release workflow (scripts/release-files.mjs) for 0.23.1.
class Ssqch < Formula
  desc "Website builder that shows what each edit changed"
  homepage "https://github.com/reverentgeek/sitesquatch"
  url "https://registry.npmjs.org/ssqch/-/ssqch-0.23.1.tgz"
  sha256 "d0d250b9e4b1648b6362173e93d0d0303d00668d92f8e0c2c91a1e89511b52e5"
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
