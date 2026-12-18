class Hellbeast < Formula
  desc "Review AI code changes locally and minimize Git patches"
  homepage "https://github.com/david1011pro/HellBeast"
  url "https://github.com/david1011pro/HellBeast/releases/download/v0.3.0/hellbeast-0.3.0.tgz"
  sha256 "9fdcc32783c8205e5cd19c1e546fced089348ebb7ed2379c458e05f2567fa6bf"

  depends_on "git"
  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"hellbeast").write <<~SH
      #!/bin/bash
      export PATH="#{Formula["git"].opt_bin}:$PATH"
      exec "#{Formula["node"].opt_bin}/node" --preserve-symlinks --preserve-symlinks-main "#{opt_libexec}/cli.js" "$@"
    SH
  end

  test do
    assert_equal version.to_s, JSON.parse(shell_output("#{bin}/hellbeast --version")).fetch("version")
    demo = JSON.parse(shell_output("#{bin}/hellbeast demo"))
    assert_equal true, demo.fetch("workspacePreserved")
    assert_equal 4, demo.fetch("findings").size
  end
end
