class Beastfly < Formula
  desc "Terminal mod manager for Hollow Knight: Silksong"
  homepage "https://faarisaahmed.github.io/Beastfly/"
  url "https://github.com/faarisaahmed/Beastfly/releases/download/v0.2.2/beastfly-0.2.2.tar.gz"
  sha256 "ec68409e8ec23fed99d1b1a68d6d46e39149e3db3ce14bdf1c2d3cd828b729ee"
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
