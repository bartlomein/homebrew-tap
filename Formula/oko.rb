class Oko < Formula
  desc "Code search for coding agents, with exact excerpts from your code"
  homepage "https://github.com/bartlomein/oko"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bartlomein/oko/releases/download/v1.0.2/oko-v1.0.2-aarch64-apple-darwin.tar.gz"
      sha256 "a5507b12cd84ff8a8dfa62b716971e25254a51e700189bab902a8aa432a6c491"
    end
    on_intel do
      url "https://github.com/bartlomein/oko/releases/download/v1.0.2/oko-v1.0.2-x86_64-apple-darwin.tar.gz"
      sha256 "af90c9160cefa502a6019dee91edf9a4162c7787d2e9c75f34a67fe893d55e3e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bartlomein/oko/releases/download/v1.0.2/oko-v1.0.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f159796aa260fba877e27b25888fd8c85831d3cd22ea955b5ff2af52f3cc6b71"
    end
    on_intel do
      url "https://github.com/bartlomein/oko/releases/download/v1.0.2/oko-v1.0.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f138206487bf8e06d17489420e930165b19f3271fdf36e2fa39bf334aed6ed23"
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
