class Fsp < Formula
  desc "File-tree routing for Flutter: the fsp code generator"
  homepage "https://github.com/fespalier/fespalier"
  version "0.27.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/fespalier/fespalier/releases/download/v0.27.0/fsp-aarch64-apple-darwin.tar.gz"
      sha256 "dd22b846cecdcaaad5bfaa01f4cd25237a906742c089d673ce14a8d176c3c07a"
    elsif Hardware::CPU.intel?
      url "https://github.com/fespalier/fespalier/releases/download/v0.27.0/fsp-x86_64-apple-darwin.tar.gz"
      sha256 "5094cebb327649ebe85b8c3326fcf02942f6a64004268ecc3d6fd895dd1bebef"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/fespalier/fespalier/releases/download/v0.27.0/fsp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b05f9b37d4d487eb6bb7a487dc3fe6592428dc49b9ce41de08ab8def6793d877"
    elsif Hardware::CPU.intel?
      url "https://github.com/fespalier/fespalier/releases/download/v0.27.0/fsp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "57972edd882096b0f02777811ae50fa3501b0cc117e559f67012951294d61fb5"
    end
  end

  def install
    bin.install "fsp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fsp --version")
  end
end
