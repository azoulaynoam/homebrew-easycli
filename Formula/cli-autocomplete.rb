class CliAutocomplete < Formula
  desc "In-terminal CLI autocomplete for zsh"
  homepage "https://github.com/azoulaynoam/EasyCLI"
  url "https://github.com/azoulaynoam/EasyCLI/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "6aec3994ba8a9e433f66048f6ff4ca8d11f585b35bc903deae06b7ae9938d00c"
  license "MIT"
  head "https://github.com/azoulaynoam/EasyCLI.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/engine")
    pkgshare.install "zsh/cli-autocomplete.zsh"
    (pkgshare/"specs").install Dir["specs/bundled/*.json"]
  end

  def caveats
    plugin = pkgshare/"cli-autocomplete.zsh"
    <<~EOS
      To enable zsh integration, run:
        #{bin}/cli-autocomplete install --plugin #{plugin}

      Then restart zsh or run: source ~/.zshrc

      Optional bundled command specs:
        export CLI_AC_SPECS_DIR="#{pkgshare}/specs"
    EOS
  end

  test do
    assert_equal "disabled", shell_output("#{bin}/cli-autocomplete status").strip
  end
end