class Cuet < Formula
  desc "CLI for managing infrastructure deployment using the cuet framework"
  homepage "https://github.com/medulla-sh/cuet"
  version "0.10.3"

  depends_on "cue" => :recommended
  depends_on "opentofu" => :recommended
  depends_on "tfmigrate" => :recommended

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/medulla-sh/cuet/releases/download/cli%2F0.10.3/cuet-0.10.3-aarch64-apple-darwin.tar.gz"
      sha256 "8e25a88ef6aabeb62d88caeb5644960bf2ddda64fdaa5ab103f37ce19f6c39c6"
    else
      url "https://github.com/medulla-sh/cuet/releases/download/cli%2F0.10.3/cuet-0.10.3-x86_64-apple-darwin.tar.gz"
      sha256 "e09424ee617fb54055f77ed76626d4942899cfb1fa00d18ad3f4073e5dc8145e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/medulla-sh/cuet/releases/download/cli%2F0.10.3/cuet-0.10.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0d22899a07560c416596b6ada5fc7fcd4aca9137b3d65b1f861710e6b161f5ec"
    else
      url "https://github.com/medulla-sh/cuet/releases/download/cli%2F0.10.3/cuet-0.10.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b42dca5c6d89737ebaa677fc0716d00cdf7a08c035d910e03b715b573f0453f3"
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
