class Fin < Formula
  desc "Ledgerly finance CLI for ledger management, statements, and audits"
  homepage "https://github.com/Undrift/homebrew-tap"
  url "https://github.com/Undrift/homebrew-tap/releases/download/fin-v0.3.0/fin-0.3.0.tar.gz"
  sha256 "289a244aa45d191f53fb67889914720cd4b4ea2e2abf4d89f82ff53681ed281c"

  depends_on "node"

  def install
    libexec.install "fin", "cli", "README.md"
    bin.install_symlink libexec/"fin"
  end

  def caveats
    <<~EOS
      Sign in once, approving this machine in your browser:
        fin login --app-url https://YOUR_LEDGERLY_APP
      fin keeps only the token the app issues it (~/.config/fin); the app
      runs every command. Scripts can set FIN_APP_URL and FIN_TOKEN instead.
      Backups default to the current directory's backups/ folder.
    EOS
  end

  test do
    assert_match "fin 0.3.0", shell_output("#{bin}/fin --version")
    assert_match "Usage: fin", shell_output("#{bin}/fin --help")
    (testpath/"empty-backup").mkpath
    assert_match "no manifest.json", shell_output("#{bin}/fin backup verify #{testpath}/empty-backup 2>&1", 1)
  end
end
