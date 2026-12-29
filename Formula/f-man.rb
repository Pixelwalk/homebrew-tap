class FMan < Formula
  desc "Simple terminal utility for installing, uninstalling, and cleaning up Linux apps"
  homepage "https://github.com/Pixelwalk/f-man"
  version "1.0.0"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/Pixelwalk/f-man/releases/download/v1.0.0/f-man_1.0.0_linux_amd64"
      sha256 "60810be4b5b6646dd9585523bffc46edd0898f7214ede6e21dc8c0976ab17b0f"
    end

    on_arm do
      url "https://github.com/Pixelwalk/f-man/releases/download/v1.0.0/f-man_1.0.0_linux_arm64"
      sha256 "bdd49289f53038a11880ecd6055ccf72feb63a30df44299a26950c4ff9b45b88"
    end
  end

  def install
    if Hardware::CPU.intel?
      bin.install "f-man_1.0.0_linux_amd64" => "f-man"
    elsif Hardware::CPU.arm?
      bin.install "f-man_1.0.0_linux_arm64" => "f-man"
    end
  end

  test do
    assert_match "f-man", shell_output("#{bin}/f-man --help")
  end
end
