# Formula/datadash.rb
class Datadash < Formula
  desc "An instant, pipe-able terminal dashboard for structured data"
  homepage "https://datadash.dev"
  version "1.2.1"
  license "Proprietary" # Or your specific license

  on_macos do
    if Hardware::CPU.intel?
      url "https://download.datadash.dev/v1.2.1/datadash-x86_64-macos.tar.gz"
      sha256 "d9102b08082a01dfc6d2252b7338f6d9f1c41b87c94f8350ae9074e1ec8de94e"
    elsif Hardware::CPU.arm?
      url "https://download.datadash.dev/v1.2.1/datadash-aarch64-macos.tar.gz"
      sha256 "bd2fe1bbb25158b30ee9df0bc3035377dbfff81ebfa6145644485f7ca61efb88"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://download.datadash.dev/v1.2.1/datadash-x86_64-linux.tar.gz"
      sha256 "5753c27d809187eed4443c81b879cfb5e74d8e2d4548e70f4518bd2da2d205c2"
    end
    # Note: No aarch64-linux block, as per your install.sh logic
  end

  def install
    bin.install "datadash"
  end

  test do
    system "#{bin}/datadash", "--version"
  end
end