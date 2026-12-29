class Texastoast < Formula
  include Language::Python::Virtualenv

  desc "Python RPG engine with I2C hardware abstraction for magmacrunch game systems"
  homepage "https://magmacrunch.com/ware/texastoast/"
  url "https://files.pythonhosted.org/packages/fc/d2/93cc3e4e0a25546d8ef9aa494f87a5f878d5a5e7f0b300d18ff3e309ea12/texastoast-0.13.1.tar.gz"
  sha256 "f94f1a9f2f933c710098b1c474527015d8b54a702c76311a26959d299371d4f4"
  license "PolyForm-Noncommercial-1.0.0"

  bottle do
    root_url "https://github.com/magmacrunch-media/homebrew-tap/releases/download/texastoast-0.13.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "cd0c4e097f253482799e77cf03a9c758073fcd57614f1340d39e459201627269"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "7a9c3edd080469ae40d4563ed0253ab38851fbd2efbdd38f3d75b09fcddd3038"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "6fd0cea9f1233bc4b0aa68ebdde68de453f3f38d30383bbc40a9a84193693a8c"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "07084b649d39bc0baa79491ec7085f3e7e6765c99ac55331dae2d1cfbf667221"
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
