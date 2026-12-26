class Oko < Formula
  desc "Code search for coding agents, with exact excerpts from your code"
  homepage "https://github.com/bartlomein/oko"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bartlomein/oko/releases/download/v1.0.3/oko-v1.0.3-aarch64-apple-darwin.tar.gz"
      sha256 "cf8eb3bab81373d05da6b9adbc3d4123d10f19a3a96672c06a71c389927168fe"
    end
    on_intel do
      url "https://github.com/bartlomein/oko/releases/download/v1.0.3/oko-v1.0.3-x86_64-apple-darwin.tar.gz"
      sha256 "60462faabaf31e29dd2d08b04405a1403edfd3e08a0942bc268edc658934b43c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bartlomein/oko/releases/download/v1.0.3/oko-v1.0.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "67d88d327cbdd937fc43ffaa8332dcf35dc871f5d5efda629e963392c437d955"
    end
    on_intel do
      url "https://github.com/bartlomein/oko/releases/download/v1.0.3/oko-v1.0.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d4724dd257193e00739856a8a5a4c6d6df39b47ddcb34124b755d100549bad24"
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
