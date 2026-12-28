class Texastoast < Formula
  include Language::Python::Virtualenv

  desc "Python RPG engine with I2C hardware abstraction for magmacrunch game systems"
  homepage "https://github.com/magmacrunch-media/texastoast"
  url "https://files.pythonhosted.org/packages/f2/d9/0e2bfa845381f24604ab5456e6d497d214f0324f1bb5dd8b61515be30c78/texastoast-0.13.0.tar.gz"
  sha256 "6f1d94d5fa74ea92df9c52f5c1d281beae081b1c2b220ae9a50ddf7af7f91da4"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/magmacrunch-media/homebrew-tap/releases/download/texastoast-0.13.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "b1000f253b72c25262becb4cf90879406f6d98c1ba3849a240f55acf1ba80795"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "de47e2a679732397dc1e641478f3a2f05cbc4a1f667dbe1d34c3bec4cfe77efb"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "5a144d133e611ed58b2ea7227cdda844cb6a240727e66009e945243cd6084f70"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "6d05d543104119bbf48a996051282526b01508bf9d7e1248c8638fb473dc0cb6"
  end

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  test do
    # The virtualenv's own interpreter, not bin/. virtualenv_install_with_resources
    # builds the venv under libexec and links only console scripts into bin, so
    # there is no bin/python3.12 here to run this with.
    output = shell_output("#{libexec}/bin/python -c 'import texastoast; print(texastoast.__version__)'")
    assert_match version.to_s, output
  end
end
