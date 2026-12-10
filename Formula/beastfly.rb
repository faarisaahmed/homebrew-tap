class Beastfly < Formula
  desc "Terminal mod manager for Hollow Knight: Silksong"
  homepage "https://faarisaahmed.github.io/Beastfly/"
  url "https://github.com/faarisaahmed/Beastfly/releases/download/vVERSION/beastfly-VERSION.tar.gz"
  sha256 "SHA256"
  license "MIT"

  depends_on "python@3.15"

  def install
    libexec.install "beastfly"
    python = Formula["python@3.15"].opt_bin/"python3.15"
    (bin/"beastfly").write <<~SH
      #!/bin/sh
      PYTHONPATH="#{libexec}${PYTHONPATH:+:$PYTHONPATH}" exec "#{python}" -m beastfly "$@"
    SH
  end

  def caveats
    <<~EOS
      Run `beastfly` to find Silksong and set up the mod loader.
      Update with: brew upgrade beastfly
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/beastfly --version")
  end
end
