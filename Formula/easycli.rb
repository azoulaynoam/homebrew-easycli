class Easycli < Formula
  desc "EasyCLI — in-terminal autocomplete for zsh"
  homepage "https://github.com/azoulaynoam/EasyCLI"
  url "https://github.com/azoulaynoam/EasyCLI/archive/refs/tags/v1.0.3.tar.gz"
  sha256 "9c29c637821c4dea77aaf434207c7e13c7a9875f9b76b0782ec3eab0396d9de2"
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