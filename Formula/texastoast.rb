class Texastoast < Formula
  include Language::Python::Virtualenv

  desc "Python RPG engine with I2C hardware abstraction for magmacrunch game systems"
  homepage "https://magmacrunch.com/ware/texastoast/"
  url "https://files.pythonhosted.org/packages/4e/c2/1ef7f92c72b9b6696b2ff836ca474dd77f33289a52d1a38218e228066162/texastoast-0.17.0.tar.gz"
  sha256 "a89b36fc3ca8ba9e21b5de4a058b92af31ea8e5d36e8ddc3d50faa68cd8ad267"
  license "PolyForm-Noncommercial-1.0.0"

  bottle do
    root_url "https://github.com/magmacrunch-media/homebrew-tap/releases/download/texastoast-0.17.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "ac8fa204b5a8388b30a3ca1ab867d0509601c94b4b574794d769aa5cbcc8f91d"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "459beba9bd5aab88be6772e12c50cf1c8a3e114eab4e72a5c4b400cc5d30126d"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "6afab786911bc9ab3f147c845b774df31d7793c5d24e2309e9f8846e49f8fc78"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "71b00334ee4d76dbf69c75ea92c61ba2f42521d2dcf5cceec4dc6aa4ca5ec193"
  end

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
