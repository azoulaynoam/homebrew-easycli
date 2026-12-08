class Easycli < Formula
  desc "EasyCLI — in-terminal autocomplete for zsh"
  homepage "https://github.com/azoulaynoam/EasyCLI"
  url "https://github.com/azoulaynoam/EasyCLI/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "77ac3a34e8f061cd6cc3f52e53f1ea4e4fc9b3600ce31504743f6eb15dcb082a"
  license "MIT"
  head "https://github.com/azoulaynoam/EasyCLI.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/engine")
    pkgshare.install "zsh/easycli.zsh"
    (pkgshare/"specs").install Dir["specs/bundled/*.json"]
    (bin/"cli-autocomplete").make_symlink bin/"easycli"
  end

  def caveats
    plugin = pkgshare/"easycli.zsh"
    <<~EOS
      To enable zsh integration, run:
        #{bin}/easycli install --plugin #{plugin}

      Then restart zsh or run: source ~/.zshrc

      Optional bundled command specs:
        export CLI_AC_SPECS_DIR="#{pkgshare}/specs"
    EOS
  end

  test do
    assert_equal "disabled", shell_output("#{bin}/easycli status").strip
  end
end