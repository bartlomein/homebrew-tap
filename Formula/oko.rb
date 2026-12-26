class Oko < Formula
  desc "Code search for coding agents, with exact excerpts from your code"
  homepage "https://github.com/bartlomein/oko"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bartlomein/oko/releases/download/v1.0.0/oko-v1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "f75de1b64e1545b456dcefc23c7fd6bf175e1a34cf19b89f00731194b70f0591"
    end
    on_intel do
      url "https://github.com/bartlomein/oko/releases/download/v1.0.0/oko-v1.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "4b86c3c1c19fae7466d5a82967b1388e7ebdfceb5a769c11e91cea49c523afd2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bartlomein/oko/releases/download/v1.0.0/oko-v1.0.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aaa7519fba42fdb3bdf03da07cc7c9833ae30efd1dd18fb05131fcff8dac7dec"
    end
    on_intel do
      url "https://github.com/bartlomein/oko/releases/download/v1.0.0/oko-v1.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "86699b8bc8c5279d9e1402954adcd1caf219ac455c0caf7d226aaaa54d2e934e"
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
        oko setup --client opencode    # or claude, codex, cursor, pi, all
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
