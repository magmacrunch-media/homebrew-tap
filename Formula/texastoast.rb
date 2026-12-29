class Texastoast < Formula
  include Language::Python::Virtualenv

  desc "Python RPG engine with I2C hardware abstraction for magmacrunch game systems"
  homepage "https://magmacrunch.com/ware/texastoast/"
  url "https://files.pythonhosted.org/packages/1b/a6/c37fb375d12c810c47bf9f699119a25f2b34c5494a95ae28c248d5865c10/texastoast-0.15.0.tar.gz"
  sha256 "042fd956bef2cf43bd2e32da42f2ec6cc648ada84c27924949b462b7f134200d"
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
