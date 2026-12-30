class Texastoast < Formula
  include Language::Python::Virtualenv

  desc "Python RPG engine with I2C hardware abstraction for magmacrunch game systems"
  homepage "https://magmacrunch.com/ware/texastoast/"
  url "https://files.pythonhosted.org/packages/bf/97/8682e442dd4d339d2cc1b7d707e7c225ed1cf320bdbf6d47765e9c848d76/texastoast-0.15.1.tar.gz"
  sha256 "bb895c5cac6def3d7be18c5931822323a1010389c0134c281ff1ca2ebfeb90f0"
  license "PolyForm-Noncommercial-1.0.0"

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
