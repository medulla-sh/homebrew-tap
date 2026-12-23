class Cuet < Formula
  desc "CLI for managing infrastructure deployment using the cuet framework"
  homepage "https://github.com/medulla-sh/cuet"
  version "0.12.1"

  depends_on "cue" => :recommended
  depends_on "opentofu" => :recommended
  depends_on "tfmigrate" => :recommended

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/medulla-sh/cuet/releases/download/cli%2F0.12.1/cuet-0.12.1-aarch64-apple-darwin.tar.gz"
      sha256 "3dd0fc98c42bbf50bb421f7cef4ba7e719ed31f6c0c4a40b335e66971d074e1d"
    else
      url "https://github.com/medulla-sh/cuet/releases/download/cli%2F0.12.1/cuet-0.12.1-x86_64-apple-darwin.tar.gz"
      sha256 "38a5fbe8096590c1cd0ac2c8efd5f226ad04ea90bb75d5c2ef844636dfada9ec"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/medulla-sh/cuet/releases/download/cli%2F0.12.1/cuet-0.12.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a145da6238a8b0a47b1fd39bf3861c4f4a70a5c80bc1677e2099683b6898c6bf"
    else
      url "https://github.com/medulla-sh/cuet/releases/download/cli%2F0.12.1/cuet-0.12.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5e3c4ccafe4696cc5e1073ac28111f42a6bdc0d977d22da6fdb8400c5f966535"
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
