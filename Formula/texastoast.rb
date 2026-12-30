class Texastoast < Formula
  include Language::Python::Virtualenv

  desc "Python RPG engine with I2C hardware abstraction for magmacrunch game systems"
  homepage "https://magmacrunch.com/ware/texastoast/"
  url "https://files.pythonhosted.org/packages/5d/df/fc2651dbbb4cb95bac0ffed1243e135cb6e552251d8f5f40a3703bb46f2b/texastoast-0.15.2.tar.gz"
  sha256 "327e14f992fdd26e371323e25a0dc00b14d6ffeff7c30c80eccffd324b703b9a"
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
