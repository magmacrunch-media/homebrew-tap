class Texastoast < Formula
  include Language::Python::Virtualenv

  desc "Python RPG engine with I2C hardware abstraction for magmacrunch game systems"
  homepage "https://magmacrunch.com/ware/texastoast/"
  url "https://files.pythonhosted.org/packages/5c/6f/73e9dc3db581c51f1f8d383c3126e9f8d98eed29712b1af478eeed24ecff/texastoast-0.16.0.tar.gz"
  sha256 "ed65e0c5573033430d0bab3ffe2d3b8d94330c87d8d00350f5c2ad479fbf8351"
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
