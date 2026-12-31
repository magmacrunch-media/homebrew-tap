class Magmacrunch < Formula
  include Language::Python::Virtualenv

  desc "Terminal arcade - a card grid of every installed cabinet"
  homepage "https://magmacrunch.com/ware/magmacrunch/"
  url "https://files.pythonhosted.org/packages/63/b3/04c13d8b96ffcb9f675f1eb8492b2ea3ee619e4225730bc2e40965adc83b/magmacrunch-1.1.0.tar.gz"
  sha256 "c34fab3cf10ff4c5a3771b4f72cc7e08d9e1230e34b2cbfb16cfabe9af3feaad"
  # Not an open-source licence. The engine underneath (texastoast) is
  # Apache-2.0; the arcade and the games it seats are not, and a package cannot
  # be more permissive than what it depends on.
  license "PolyForm-Noncommercial-1.0.0"

  bottle do
    root_url "https://github.com/magmacrunch-media/homebrew-tap/releases/download/magmacrunch-1.1.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "4bb9babdaecf6a9d9cd3ebec83e92fa739f8069d30ebf4914aa25b2c78ff8c6a"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "37fbe26aeae55f5cce078742d0478df030af1cfa9582a3e19918a6706696c973"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "6fcd19d8fe48a4124cfcf4385345602ef308495982bc6d03593fb5f8b5509c99"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "d0664110984e9432a24822709439b57b41a54735a20c6b8bf374b234925df3e3"
  end

  depends_on "python@3.12"

  resource "linkify-it-py" do
    url "https://files.pythonhosted.org/packages/eb/8a/96f4a7347bf753e2b383d4b6234ad3a913549015472884c85ff3705b6663/linkify_it_py-2.2.3.tar.gz"
    sha256 "a0b0f5a80780d0898e414976c3f1aebba64247f2cdcefaa3f9565a8e1af7a767"
  end

  resource "magma-py" do
    url "https://files.pythonhosted.org/packages/8d/6f/7726e0dbee58958d32952ea1070f9a200118be1e59bac8826097e44e9241/magma_py-0.2.0.tar.gz"
    sha256 "28ed109db0c9befcfe5724fe32586ce61a23a4ee5a881992c24011119df7298a"
  end

  resource "magmacrunch-backgammon" do
    url "https://files.pythonhosted.org/packages/c5/c2/1c34bc3dfc7957c20c3000307fd6ab9cfb07c23ff80a1d276621944920c8/magmacrunch_backgammon-0.1.4.tar.gz"
    sha256 "4058ca040ee7c3cdca6e9fc3c81e42d99b9e3eef93721c2187b9739ff7393efe"
  end

  resource "magmacrunch-caldera" do
    url "https://files.pythonhosted.org/packages/07/e8/c8df1a16669f83c504bfa3e7faed96f97201f45dcc118618b90bfe0f6169/magmacrunch_caldera-0.1.2.tar.gz"
    sha256 "be2386bec3b52a092d2c1ca81bef2e6aedf7059bc83bb42f563dbd0db63dc8de"
  end

  resource "magmacrunch-checkers" do
    url "https://files.pythonhosted.org/packages/2c/fb/b674d965acf64b7fd013be59ce5c4d229858b57dabdfcfeae5b295bb74bf/magmacrunch_checkers-0.1.4.tar.gz"
    sha256 "9f33d4a9be60474e23dcadf7a27025aed8f3c31573627aa3b58513d555a8eeac"
  end

  resource "magmacrunch-chess" do
    url "https://files.pythonhosted.org/packages/56/2c/0b85ecc5195dadf02329e06314d5841107f314fefae7a73fdf838df7c53b/magmacrunch_chess-0.1.5.tar.gz"
    sha256 "858bd99ae2c416fefe5454dd5abb224911edc502064339ead5e40f0cb168125c"
  end

  resource "magmacrunch-chinese-checkers" do
    url "https://files.pythonhosted.org/packages/ee/33/0803b412253e188679277cdeaa5696759d0ac11890cb0a828974efedbcce/magmacrunch_chinese_checkers-0.1.4.tar.gz"
    sha256 "a1e3f99dbf34b46689a1f595fc1797f64f94c3978f66f206957eb3e18492f7c3"
  end

  resource "magmacrunch-cribbage" do
    url "https://files.pythonhosted.org/packages/14/63/d4c425d1ce1776ecd53eb7bd5ad133c8ff7df174e6581538e983ef8bad10/magmacrunch_cribbage-0.1.4.tar.gz"
    sha256 "62d75a3cffac18ba891157af3110e12ee154f2f3c6a40b2150ec9e6588537d23"
  end

  resource "magmacrunch-fifteen-puzzle" do
    url "https://files.pythonhosted.org/packages/ee/b5/4daca33bab1db3529f834ca8f35b9ccb46d1c62497416f128907c8f74d5f/magmacrunch_fifteen_puzzle-0.1.3.tar.gz"
    sha256 "efb702b632add90c97b5d116f3311a6bbd1c5f66d86a314b0d443ca09da22848"
  end

  resource "magmacrunch-george-boole" do
    url "https://files.pythonhosted.org/packages/7c/4f/91be4d51dcf691744ffb22f138968ce4404d6f3d39e4a9240201155093d7/magmacrunch_george_boole-0.6.0.tar.gz"
    sha256 "ec4cd65019fa4690988c6e4ff03b18e317a8a3e95568e24b7c5ac2ab53153376"
  end

  resource "magmacrunch-jhc" do
    url "https://files.pythonhosted.org/packages/d1/ee/cd571bf238d2db426672ae09e6dbb4d1b77dd5cc0f03da5c4025b525dc1e/magmacrunch_jhc-0.1.2.tar.gz"
    sha256 "93060f429c4b89a30950ae4b4a2fbcfc6f65c0ae272a45043eb65177b792980f"
  end

  resource "magmacrunch-moonlight-drift" do
    url "https://files.pythonhosted.org/packages/35/86/f81909906ca7dde68aecc0d44184e01fa5acf007b3d4c646bf32b4f2e871/magmacrunch_moonlight_drift-0.5.4.tar.gz"
    sha256 "d282e8548274a4d871d7d0364bc4bf0bd3f0888aa2161efd7e65d326bdcb2f8b"
  end

  resource "magmacrunch-nelikko" do
    url "https://files.pythonhosted.org/packages/03/d2/30aa66304081f082c9e09490a67d0cb8ff84b967c452a7e4ce4fff2acf34/magmacrunch_nelikko-0.1.2.tar.gz"
    sha256 "52a342b4b33507083f26634117791a7f354b61de17ea2c107502448ad04a0520"
  end

  resource "magmacrunch-roderick-tron" do
    url "https://files.pythonhosted.org/packages/b4/b5/35c816b60425b308815140c8b0d46e6fc6d5d0f54ed30d182415a2b66b42/magmacrunch_roderick_tron-0.1.1.tar.gz"
    sha256 "eda5d2e859f0040a5e66b8e27f88fcc277168adb2db3dbf7328b44090f65dc80"
  end

  resource "magmacrunch-scandinavian-stud" do
    url "https://files.pythonhosted.org/packages/50/4b/0535bd11a7ee5d3c14333b5e9d2064e79589af8c76ce4ba82a6076ceada7/magmacrunch_scandinavian_stud-0.1.3.tar.gz"
    sha256 "b618002eb46398205be3e59c70a7e291704090971e9a4976a5e53554b9e422eb"
  end

  resource "magmacrunch-solitaire" do
    url "https://files.pythonhosted.org/packages/51/1e/3413d1ac4c2167ff4db55734e48f0b851d8433bd9a1a4f172dcd6d9ac7a1/magmacrunch_solitaire-0.1.2.tar.gz"
    sha256 "500560370272af783c5d060c2e3bcb2e59cf7bf461fd77ea3f78204c7b1c3808"
  end

  resource "magmacrunch-tarot" do
    url "https://files.pythonhosted.org/packages/a8/5e/41ad6caaa3ffcf66652a8af694a938d4217699c0ff93940a1c8e3e3dd5f4/magmacrunch_tarot-0.1.3.tar.gz"
    sha256 "8e13406bfa3c4c47654264371b5d1bb583c25c630d31b72f9ea9caca42454aee"
  end

  resource "magmacrunch-thld" do
    url "https://files.pythonhosted.org/packages/ff/5d/3e9557981885034456c5637a3ab685acaad71394921a78c4ea4c21d28b0e/magmacrunch_thld-0.5.5.tar.gz"
    sha256 "ee53865f90dcb04cd06f3576d219618ee2e5795f10927d81ca93df04e63270b1"
  end

  resource "magmacrunch-threes" do
    url "https://files.pythonhosted.org/packages/94/c9/bc196002090bf60d63aac52a837fb3d3e007d70817986df9fd84d1d61564/magmacrunch_threes-0.2.3.tar.gz"
    sha256 "a53c13b2a22ceadcee27259f6be6c8ae6ac7b77bf1a31a5a7fc9f5dc0b916725"
  end

  resource "magmacrunch-two-to-the-n" do
    url "https://files.pythonhosted.org/packages/8e/d3/770f0837c8d8b382259d8a649a82cd92926f773c86691a7fb46ff6ee64a7/magmacrunch_two_to_the_n-0.1.3.tar.gz"
    sha256 "ac188c1f796bffa045def6dfb4ceae50261bbf33f20e36104b03a2545cfecf70"
  end

  resource "markdown-it-py" do
    url "https://files.pythonhosted.org/packages/d6/42/7307c420a8571c10f5a10ecc9f5cccbb433093f4ba69e03f32efb09e05e6/markdown_it_py-4.4.0.tar.gz"
    sha256 "fd3818d620986c906b06e15cd8d2013a55fe58c948ce1fe6f2ebf926145a0503"
  end

  resource "mdit-py-plugins" do
    url "https://files.pythonhosted.org/packages/29/89/fdbd5e6b47375564709eacb00d1c546e5f707d2a4e834e40ba8e7f77460d/mdit_py_plugins-0.8.0.tar.gz"
    sha256 "7a6e8cfb7e01906ea60ac6d81b2375090a06e32484fcf2f6aa55dd56b00c3c26"
  end

  resource "mdurl" do
    url "https://files.pythonhosted.org/packages/d6/54/cfe61301667036ec958cb99bd3efefba235e65cdeb9c84d24a8293ba1d90/mdurl-0.1.2.tar.gz"
    sha256 "bb413d29f5eea38f31dd4754dd7377d4465116fb207585f97bf925588687c1ba"
  end

  resource "platformdirs" do
    url "https://files.pythonhosted.org/packages/b8/8d/c3b0840a40572d99481fdec63432d5c628be59b9757f1c94252c6196a8b6/platformdirs-4.16.0.tar.gz"
    sha256 "95b650a05a7ff99a7b1dc618e19ae3fd4711431d0bd42fef3ece7d4014b6a2ef"
  end

  resource "pygments" do
    url "https://files.pythonhosted.org/packages/79/ed/5d12f19e8ad5e6a2ba0e1e10cdb1de6ee77a266065dc893645412aeb82bc/pygments-2.21.1.tar.gz"
    sha256 "53c6f74de0141a082ac434e208b3f467b4698804b75b40e5e1570f331b04243d"
  end

  resource "rich" do
    url "https://files.pythonhosted.org/packages/c0/8f/0722ca900cc807c13a6a0c696dacf35430f72e0ec571c4275d2371fca3e9/rich-15.0.0.tar.gz"
    sha256 "edd07a4824c6b40189fb7ac9bc4c52536e9780fbbfbddf6f1e2502c31b068c36"
  end

  resource "textual" do
    url "https://files.pythonhosted.org/packages/00/21/39a76b01bd5eea82a04baaca7580e105d8c59450df03998345bb2cfb307b/textual-8.2.8.tar.gz"
    sha256 "3f106a9fbc73e39dd266c9712432087de78a6d644084c7c241d6a25c3169115b"
  end

  resource "typing-extensions" do
    url "https://files.pythonhosted.org/packages/f6/cc/6253133b5bb138fc3306cebfbda2c520f545d36b5be2c7255cc528bb45d6/typing_extensions-4.16.0.tar.gz"
    sha256 "dc983d19a509c94dba722ee6abd33940f7c05a89e243c47e907eb4db6f1a43e5"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    # --list enumerates the magmacrunch.games entry point group, so this
    # exercises the seam the arcade is built on rather than just proving the
    # module imports: a cabinet that failed to install shows up as a missing
    # line here.
    output = shell_output("#{bin}/magmacrunch --list")
    assert_match "george-boole", output
    assert_match "thld", output
    assert_match "moonlight-drift", output
  end
end
