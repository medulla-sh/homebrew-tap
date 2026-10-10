class Cuet < Formula
  desc "CLI for managing infrastructure deployment using the cuet framework"
  homepage "https://github.com/medulla-sh/cuet"
  version "0.10.2"

  depends_on "cue" => :recommended
  depends_on "opentofu" => :recommended
  depends_on "tfmigrate" => :recommended

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/medulla-sh/cuet/releases/download/cli%2F0.10.2/cuet-0.10.2-aarch64-apple-darwin.tar.gz"
      sha256 "a52d5d5437c3e3ddd01467eff140d8191e6af7d0939f9a141b3c51afad2b84e3"
    else
      url "https://github.com/medulla-sh/cuet/releases/download/cli%2F0.10.2/cuet-0.10.2-x86_64-apple-darwin.tar.gz"
      sha256 "0d59b898a55c7ad8e9d6f8ff8ef54b67ad24508028e20be306dada7723726d3e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/medulla-sh/cuet/releases/download/cli%2F0.10.2/cuet-0.10.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d76249806255c9c33f0d523fc1fd9342303c641f33653c046f4d1a5e7b9fda20"
    else
      url "https://github.com/medulla-sh/cuet/releases/download/cli%2F0.10.2/cuet-0.10.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1b736cbb736f51d19c547e6449ca56b9e461da4acd7568b5ec29923b6310dcb7"
    end
  end

  def install
    bin.install "cuet"
    generate_completions_from_executable bin/"cuet", "completions"
  end

  test do
    system "#{bin}/cuet", "--help"
    assert_path_exists bash_completion/"cuet"
    assert_path_exists fish_completion/"cuet.fish"
    assert_path_exists zsh_completion/"_cuet"
  end
end
