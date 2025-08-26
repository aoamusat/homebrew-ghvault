class Ghvault < Formula
  include Language::Python::Virtualenv

  desc "GitHub Environment Secrets Management Tool - Automate uploading secrets from .env files to GitHub environments"
  homepage "https://github.com/aoamusat/ghvault"
  url "https://files.pythonhosted.org/packages/76/69/97f4f88577c2f72f6ad4ee769dd4223dfb8fd2551afed9f6a689fcb9a8b7/ghvault-1.0.0.tar.gz"
  sha256 "061361506c5c67c4fff8beabe2162f9e58f9fac405313da7eada2fa6dfdd8378"
  license "MIT"

  depends_on "python@3.11"

  resource "click" do
    url "https://files.pythonhosted.org/packages/source/c/click/click-8.1.7.tar.gz"
    sha256 "ca9853ad459e787e2192211578cc907e7594e294c7ccc834310722b41b9ca6de"
  end

  resource "httpx" do
    url "https://files.pythonhosted.org/packages/source/h/httpx/httpx-0.28.1.tar.gz"
    sha256 "75e98c5f16b0f35b567856f597f06ff2270a374470a5c2392242528e3e3e42fc"
  end

  resource "pynacl" do
    url "https://files.pythonhosted.org/packages/a7/22/27582568be639dfe22ddb3902225f91f2f17ceff88ce80e4db396c8986da/PyNaCl-1.5.0.tar.gz"
    sha256 "8ac7448f09ab85811607bdd21ec2464495ac8b7c66d146bf545b0f08fb9220ba"
  end

  resource "tqdm" do
    url "https://files.pythonhosted.org/packages/source/t/tqdm/tqdm-4.67.1.tar.gz"
    sha256 "f8aef9c52c08c13a65f30ea34f4e5aac3fd1a34959879d7e59e63027286627f2"
  end

  resource "typer" do
    url "https://files.pythonhosted.org/packages/source/t/typer/typer-0.16.1.tar.gz"
    sha256 "d358c65a464a7a90f338e3bb7ff0c74ac081449e53884b12ba658cbd72990614"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    system "#{bin}/ghvault", "--help"
  end
end
