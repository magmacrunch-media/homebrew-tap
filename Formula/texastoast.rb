class Texastoast < Formula
  include Language::Python::Virtualenv

  desc "Python RPG engine with I2C hardware abstraction for magmacrunch game systems"
  homepage "https://magmacrunch.com/ware/texastoast/"
  url "https://files.pythonhosted.org/packages/d4/87/968430cf26352643bfe101abf893aaa2dbd2144854ed984d14d94b58653e/texastoast-0.18.0.tar.gz"
  sha256 "852dd875a39eb4b203e053c1f91d575957b797380a9d0fb9fa10f4c7e27f69d1"
  license "PolyForm-Noncommercial-1.0.0"

  depends_on "python@3.12"

  resource "magma-py" do
    url "https://files.pythonhosted.org/packages/8d/6f/7726e0dbee58958d32952ea1070f9a200118be1e59bac8826097e44e9241/magma_py-0.2.0.tar.gz"
    sha256 "28ed109db0c9befcfe5724fe32586ce61a23a4ee5a881992c24011119df7298a"
  end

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
