import { spawn, spawnSync } from "node:child_process";

const toWslPath = (winPath) => {
  const normalized = winPath.replace(/\\/g, "/");
  const match = normalized.match(/^([A-Za-z]):\/(.*)$/);
  if (!match) return normalized;
  return `/mnt/${match[1].toLowerCase()}/${match[2]}`;
};

export function runCarton({ rootDir, port, args }) {
  const hasNativeCarton =
    spawnSync("carton", ["--version"], {
      cwd: rootDir,
      stdio: "ignore",
      shell: process.platform === "win32",
    }).status === 0;

  if (hasNativeCarton) {
    const proc = spawn("carton", args, {
      cwd: rootDir,
      stdio: "inherit",
      shell: process.platform === "win32",
    });
    proc.on("exit", (code) => process.exit(code ?? 0));
    return;
  }

  if (process.platform === "win32") {
    const hasWslCarton =
      spawnSync("wsl", ["bash", "-lc", "command -v carton"], {
        stdio: "ignore",
      }).status === 0;

    if (hasWslCarton) {
      const wslDir = toWslPath(rootDir);
      const escapedArgs = args.map((a) => `'${String(a).replace(/'/g, "'\\''")}'`).join(" ");
      const cmd = [
        `mkdir -p ~/.cache/tokamak-build`,
        `if [ ! -L '${wslDir}/.build' ] && [ ! -d '${wslDir}/.build' ]; then ln -s ~/.cache/tokamak-build '${wslDir}/.build'; fi`,
        `cd '${wslDir}' && carton ${escapedArgs}`,
      ].join(" && ");
      console.log(`🪟 Tự động chạy carton qua WSL2 trên port ${port}...`);
      const proc = spawn("wsl", ["bash", "-lc", cmd], {
        stdio: "inherit",
      });
      proc.on("exit", (code) => process.exit(code ?? 0));
      return;
    }
  }

  console.error(
    "❌ Không tìm thấy 'carton' trên máy.\n" +
      "   SwiftWasm và carton không có bản chạy trực tiếp trên Windows native (Git Bash / PowerShell).\n" +
      "   Để chỉ cần gõ 'npm run dev' ngay trong Git Bash mà không phải tự mở Ubuntu:\n" +
      "   1. Cài WSL2 một lần duy nhất (PowerShell Admin): wsl --install -d Ubuntu\n" +
      "   2. Cài SwiftWasm + carton bên trong WSL2\n" +
      "   Sau đó 'npm run dev' từ Git Bash sẽ tự động gọi carton qua WSL2!"
  );
  process.exit(1);
}
