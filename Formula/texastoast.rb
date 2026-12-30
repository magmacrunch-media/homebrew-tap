class Texastoast < Formula
  include Language::Python::Virtualenv

  desc "Python RPG engine with I2C hardware abstraction for magmacrunch game systems"
  homepage "https://magmacrunch.com/ware/texastoast/"
  url "https://files.pythonhosted.org/packages/5d/df/fc2651dbbb4cb95bac0ffed1243e135cb6e552251d8f5f40a3703bb46f2b/texastoast-0.15.2.tar.gz"
  sha256 "327e14f992fdd26e371323e25a0dc00b14d6ffeff7c30c80eccffd324b703b9a"
  license "PolyForm-Noncommercial-1.0.0"

  bottle do
    root_url "https://github.com/magmacrunch-media/homebrew-tap/releases/download/texastoast-0.15.2"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "8bc345d0f4714baaaf421c6fc7b3307cda30270f602a455adf6db78ff9686ed7"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "46c7db938b904a47ee4f832cce076db40f1276b2b3ab1f3cf3b09fd7d5911bf0"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "3c53ca1a9307b1775c8fe2a42d7a9eb4904b42339a292ca6ac79c29cae11bead"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "e764e8dd7c4d2af393d2fe8581d47d7d65a2e629cfb6062968b1df004c22ee2c"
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
