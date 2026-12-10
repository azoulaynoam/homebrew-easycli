class Easycli < Formula
  desc "EasyCLI — in-terminal autocomplete for zsh"
  homepage "https://github.com/azoulaynoam/EasyCLI"
  url "https://github.com/azoulaynoam/EasyCLI/archive/refs/tags/v1.0.7.tar.gz"
  sha256 "4bdd18ea5587728eeb76b22e1c9fbf3d67c52abb1d88e822314f129e5d99efb4"
  license "MIT"
  head "https://github.com/azoulaynoam/EasyCLI.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/engine")
    pkgshare.install "zsh/easycli.zsh"
    (pkgshare/"specs").install Dir["specs/bundled/*.json"]
  end

  def caveats
    plugin = pkgshare/"easycli.zsh"
    <<~EOS
      To enable zsh integration, run:
        #{bin}/easycli install --plugin #{plugin}

      Then restart zsh or run: source ~/.zshrc

      Optional bundled command specs:
        export EASYCLI_SPECS_DIR="#{pkgshare}/specs"

      Remove ~/.local/bin/cli-autocomplete if an old install shadows this formula on PATH.
    EOS
  end

  test do
    assert_equal "disabled", shell_output("#{bin}/easycli status").strip
  end
end