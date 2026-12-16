class AniNeko < Formula
  desc "Ver y descargar anime con subtítulos en español"
  homepage "https://github.com/rlssj/ani-neko"
  url "https://github.com/rlssj/ani-neko.git", tag: "v5.0.0"
  license "MIT"
  head "https://github.com/rlssj/ani-neko.git", branch: "main"

  depends_on "ffmpeg"
  depends_on "fzf"
  depends_on "jq"

  uses_from_macos "curl"
  uses_from_macos "python"

  on_linux do
    depends_on "mpv"
  end

  def install
    bin.install "ani-neko"
  end

  def caveats
    <<~EOS
      En macOS ani-neko reproduce con IINA:
        brew install --cask iina
      También admite mpv (ANI_NEKO_PLAYER=mpv) y VLC (ani-neko -v).
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ani-neko --version")
  end
end
