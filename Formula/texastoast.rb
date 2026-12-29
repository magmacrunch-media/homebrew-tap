class Texastoast < Formula
  include Language::Python::Virtualenv

  desc "Python RPG engine with I2C hardware abstraction for magmacrunch game systems"
  homepage "https://magmacrunch.com/ware/texastoast/"
  url "https://files.pythonhosted.org/packages/b1/10/cd3c2628020a482537f5d55906b40bbcd323f6025411f77c84646156320e/texastoast-0.14.0.tar.gz"
  sha256 "96bef2df99d33bcc13e45e09e509f14b3b66c8d912d7e309bba303afd8283088"
  license "PolyForm-Noncommercial-1.0.0"

  bottle do
    root_url "https://github.com/magmacrunch-media/homebrew-tap/releases/download/texastoast-0.14.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "62ed4d4a2a2c883fbd718d2c035e66eb4016305172037240251d8d022d039ed6"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "8b21eabfe0057a3299c694a7b480c9b7ba3b48489ad21b93648edcd8393d7c3b"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "5fc40acd0e108819efc25b4df7f480e5754694ac9dc7be1880f515bb3694ebf4"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "04f2c9212f0cd01d8693f074fa68d4c8ba70eb819e566f0b0d3a7e900ae6e691"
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
