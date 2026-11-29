class Fin < Formula
  desc "Ledgerly finance CLI for ledger management, statements, and audits"
  homepage "https://github.com/Undrift/homebrew-tap"
  url "https://github.com/Undrift/homebrew-tap/releases/download/fin-v0.5.1/fin-0.5.1.tar.gz"
  sha256 "7a5642a75ab9ed43e6330135078129f16094e807d357b210e05acedd4b98c393"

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
    assert_match "fin 0.5.1", shell_output("#{bin}/fin --version")
    assert_match "Usage: fin", shell_output("#{bin}/fin --help")
    (testpath/"empty-backup").mkpath
    assert_match "no manifest.json", shell_output("#{bin}/fin backup verify #{testpath}/empty-backup 2>&1", 1)
  end
end
