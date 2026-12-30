class Texastoast < Formula
  include Language::Python::Virtualenv

  desc "Python RPG engine with I2C hardware abstraction for magmacrunch game systems"
  homepage "https://magmacrunch.com/ware/texastoast/"
  url "https://files.pythonhosted.org/packages/bf/97/8682e442dd4d339d2cc1b7d707e7c225ed1cf320bdbf6d47765e9c848d76/texastoast-0.15.1.tar.gz"
  sha256 "bb895c5cac6def3d7be18c5931822323a1010389c0134c281ff1ca2ebfeb90f0"
  license "PolyForm-Noncommercial-1.0.0"

  bottle do
    root_url "https://github.com/magmacrunch-media/homebrew-tap/releases/download/texastoast-0.15.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "46eedd971510d33d372c0d7b0fd18ce009495b374c2cbdfcd1cb72626ab11d4a"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "a00125d345db7d09e54ef151a64d174d7ca71d6bf688e1a7efc3f0b12db4277c"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "047bec35f7d9ce91e9f687d326e7e787edd80dece9c7c17e71babdcc8e075bf8"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "bb43727867a797d8396c0d644dbc4a091a978244b022b2e98a75ef6a559d1713"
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
