class Cuet < Formula
  desc "CLI for managing infrastructure deployment using the cuet framework"
  homepage "https://github.com/medulla-sh/cuet"
  version "0.12.0"

  depends_on "cue" => :recommended
  depends_on "opentofu" => :recommended
  depends_on "tfmigrate" => :recommended

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/medulla-sh/cuet/releases/download/cli%2F0.12.0/cuet-0.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "b26149104584d43b18e7d129aa154b8326ea9d52bd1191ec818805642d50b8f2"
    else
      url "https://github.com/medulla-sh/cuet/releases/download/cli%2F0.12.0/cuet-0.12.0-x86_64-apple-darwin.tar.gz"
      sha256 "34ffeac751af7390a1747b4f570fb1866067f751de6679d659e46c1027bf7fbc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/medulla-sh/cuet/releases/download/cli%2F0.12.0/cuet-0.12.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "37d312353c6f2c2791ee81ba1017384744bc0631f5a39cbc50f8a51328cfc889"
    else
      url "https://github.com/medulla-sh/cuet/releases/download/cli%2F0.12.0/cuet-0.12.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9b8510a4b35a853fa509882670a5572dfef8c656f53ff5368cba77f08ff7c7d6"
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
