class Oko < Formula
  desc "Code search for coding agents, with exact excerpts from your code"
  homepage "https://github.com/bartlomein/oko"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bartlomein/oko/releases/download/v1.1.0/oko-v1.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "b2264ad1ac13411db5b975646b3da3aa8ae990988a026a5bdd2b9c10e94a2617"
    end
    on_intel do
      url "https://github.com/bartlomein/oko/releases/download/v1.1.0/oko-v1.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "ee5a7d9b68b7606d96cee9eb110d084a4fd3909141044458f19f29a3343dbf1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bartlomein/oko/releases/download/v1.1.0/oko-v1.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5090a08c0d216ac86f66b8a65d39212f3aa8b16d1d85f954e1b4dde1a25cb144"
    end
    on_intel do
      url "https://github.com/bartlomein/oko/releases/download/v1.1.0/oko-v1.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1a345d62cea3b70fbe2ce00067f5bdd0be8885f21628d2200122d3c248a48bac"
    end
  end

  def install
    # The bundled ripgrep stays private to Oko, beside its binary, so it never
    # shadows a ripgrep the user installed.
    libexec.install "oko", "rg"
    (bin/"oko").write_env_script libexec/"oko", OKO_RIPGREP: libexec/"rg"
    doc.install "README.md", "BUILD.json"
    prefix.install "LICENSE", "THIRD_PARTY_NOTICES.md", "licenses"
  end

  def caveats
    <<~EOS
      Connect Oko to a project's coding tools from inside that project:
        oko setup --client opencode    # or claude, codex, cursor, pi, antigravity, all
      Setup keeps its own copy for the projects it connects. After
      `brew upgrade oko`, run `oko upgrade` to refresh those projects.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/oko --version")
    (testpath/"app.py").write("def retry_backoff():\n    return 2\n")
    output = shell_output("#{bin}/oko ask --no-jev 'where is retry backoff defined'")
    assert_match "app.py", output
  end
end
