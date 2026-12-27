class Oko < Formula
  desc "Code search for coding agents, with exact excerpts from your code"
  homepage "https://github.com/bartlomein/oko"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bartlomein/oko/releases/download/v1.0.4/oko-v1.0.4-aarch64-apple-darwin.tar.gz"
      sha256 "d8ed57572f139d657bb9ac1979b8e8edab79870c4aeb11e5c78d92223ab73387"
    end
    on_intel do
      url "https://github.com/bartlomein/oko/releases/download/v1.0.4/oko-v1.0.4-x86_64-apple-darwin.tar.gz"
      sha256 "0f2dac7632ca525c8d666065945782670539274068b868459a2d8af7acd15c72"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bartlomein/oko/releases/download/v1.0.4/oko-v1.0.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1abf79574c7c3845fb88f50a0b041f268632ea1baa4dc608918dadb72870cb4a"
    end
    on_intel do
      url "https://github.com/bartlomein/oko/releases/download/v1.0.4/oko-v1.0.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2b32492c5f00318257b3d9bdcef36a9c78c5eaa77ed67112f8980d225eb06aa6"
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
