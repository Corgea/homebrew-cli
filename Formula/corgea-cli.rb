class CorgeaCli < Formula
  include Language::Python::Virtualenv

  desc "CLI tool for corgea"
  homepage "https://pypi.org/project/corgea-cli/"
  url "https://files.pythonhosted.org/packages/ec/0f/8ffbb8b8ad2f055e59dfea4d06e01e657bb20ad6449a348978efe18c7e6c/corgea_cli-2.0.0.tar.gz"
  sha256 "c5793768ebc5ff237c817e18a8208fc6d827c95995c9e6119e17a42913ba619f"

  depends_on "python@3.11"
  depends_on "rust" => :build

  def install
    virtualenv_install_with_resources
  end

  test do
    system "#{bin}/corgea", "--help"
  end
end
