class Cuet < Formula
  desc "CLI for managing infrastructure deployment using the cuet framework"
  homepage "https://github.com/medulla-sh/cuet"
  version "0.11.0"

  depends_on "cue" => :recommended
  depends_on "opentofu" => :recommended
  depends_on "tfmigrate" => :recommended

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/medulla-sh/cuet/releases/download/cli%2F0.11.0/cuet-0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "3bc78f3b5d7fce724a8212457ab1da49d03376f9cef13200adffa83481bc2f26"
    else
      url "https://github.com/medulla-sh/cuet/releases/download/cli%2F0.11.0/cuet-0.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "2526bb503ddcf26c435a40f5d89c053bf2a8af1a150d0783b7d06794cfb75c87"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/medulla-sh/cuet/releases/download/cli%2F0.11.0/cuet-0.11.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1975531906e226a0368695233c0f5060d94a6c194f0861d07bd98c56794ba428"
    else
      url "https://github.com/medulla-sh/cuet/releases/download/cli%2F0.11.0/cuet-0.11.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ddc2dd76f7a19a7ac5c70c70b3de82c20c8a1be3a44c32a733c257463e2a86a8"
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
