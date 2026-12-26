class Oko < Formula
  desc "Code search for coding agents, with exact excerpts from your code"
  homepage "https://github.com/bartlomein/oko"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bartlomein/oko/releases/download/v1.0.1/oko-v1.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "1b9d60d30eeb3a85f3ef4d300b83bcbc3847cdb8446251c632a59cb18a431be0"
    end
    on_intel do
      url "https://github.com/bartlomein/oko/releases/download/v1.0.1/oko-v1.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "ee3e6da51b3d6adfb2615e413331884f8c13c16584e6154c83232627251dbb88"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bartlomein/oko/releases/download/v1.0.1/oko-v1.0.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fc2f09c32e78072f57a18cbc78af143e01b3a076b76bb4f2df40985130cd9a0b"
    end
    on_intel do
      url "https://github.com/bartlomein/oko/releases/download/v1.0.1/oko-v1.0.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "013bb43a39c5faf9e95987788109ee8dd5a4be4ce2b77c0b8efda8fa0298e1b2"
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
