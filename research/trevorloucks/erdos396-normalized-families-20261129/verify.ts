import { createHash } from "node:crypto";
import { copyFileSync, existsSync, mkdtempSync, readFileSync, rmSync, writeFileSync } from "node:fs";
import { dirname, join, resolve } from "node:path";
import { tmpdir } from "node:os";
import { isDeepStrictEqual } from "node:util";
import { fileURLToPath } from "node:url";

const here = dirname(fileURLToPath(import.meta.url));
const fcArg = process.argv.slice(2).find(x => !x.startsWith("--"));
const hash = (s: string | Buffer) => createHash("sha256").update(s).digest("hex");
const manifest = JSON.parse(readFileSync(join(here, "source-manifest.json"), "utf8"));
for (const entry of manifest.files) {
  const actual = hash(readFileSync(join(here, entry.path)));
  if (actual !== entry.sha256) throw new Error("Source/reference hash mismatch: " + entry.path);
}
const checks: Array<{script:string;receipt:string;output:"stdout"|"file";args?:string[]}> = [
  { script: "symmetric-cubic-genus-two-checks.ts", receipt: "symmetric-cubic-genus-two-checks.json", output: "stdout" },
  { script: "quadratic_fiber_obstructions_audit.ts", receipt: "quadratic_fiber_obstructions_audit.json", output: "file", args: ["{receipt}"] },
  { script: "cubic-width-five-seed-checks.ts", receipt: "cubic-width-five-seed-checks.json", output: "stdout" },
  { script: "normalization-diagnostics.ts", receipt: "normalization-diagnostics.json", output: "stdout" },
  { script: "linear_plus_checks.ts", receipt: "linear_plus_checks.json", output: "file" },
  { script: "signed-taylor-checks.mjs", receipt: "signed-taylor-checks.json", output: "stdout" },
  { script: "split-linear-phase-census.ts", receipt: "split-linear-phase-census.json", output: "stdout" },
  { script: "split_linear_transfer_audit.ts", receipt: "split_linear_transfer_audit.json", output: "stdout" },
  { script: "quadratic_transfer_checks.ts", receipt: "quadratic_transfer_checks.json", output: "file" },
  { script: "cubic-residue-optimum.ts", receipt: "cubic-residue-optimum.json", output: "stdout" },
  { script: "cubic_optimum_independent_checks.ts", receipt: "cubic_optimum_independent_checks.json", output: "file" },
];
const temporary = mkdtempSync(join(tmpdir(), "erdos396-normalized-check-"));
const results: any[] = [];
const started = new Date().toISOString();
let lean: any = { replayed: false, reason: "No prepared Formal Conjectures checkout supplied." };
try {
  for (const item of checks) {
    copyFileSync(join(here, item.script), join(temporary, item.script));
    const before = Date.now();
    const z = Bun.spawnSync({ cmd: [process.execPath, join(temporary, item.script), ...(item.args??[]).map(x=>x==="{receipt}"?join(temporary,item.receipt):x)], cwd: temporary, stdout: "pipe", stderr: "pipe" });
    const stdout = new TextDecoder().decode(z.stdout);
    const stderr = new TextDecoder().decode(z.stderr);
    if (z.exitCode !== 0) throw new Error(item.script + "\n" + stdout + "\n" + stderr);
    const text = item.output === "stdout" ? stdout : readFileSync(join(temporary, item.receipt), "utf8");
    const actual = JSON.parse(text);
    const expected = JSON.parse(readFileSync(join(here, item.receipt), "utf8"));
    if (!isDeepStrictEqual(actual, expected)) throw new Error("Structured reference mismatch: " + item.script);
    results.push({ script: item.script, reference: item.receipt, sourceSha256: hash(readFileSync(join(here, item.script))), exitCode: z.exitCode, exactReferenceMatch: true, durationMs: Date.now() - before });
    console.log(JSON.stringify({ passed: item.script, durationMs: Date.now() - before }));
  }
  if (fcArg) {
    const fc = resolve(fcArg);
    const before = Date.now();
    const z = Bun.spawnSync({ cmd: [process.execPath, join(here, "verify-centered-residue.ts"), fc, "--record"], cwd: here, stdout: "pipe", stderr: "pipe" });
    const stdout = new TextDecoder().decode(z.stdout), stderr = new TextDecoder().decode(z.stderr);
    if (z.exitCode !== 0) throw new Error("Lean verification failed\n" + stdout + "\n" + stderr);
    const summary = JSON.parse(stdout);
    if (!summary.allPassed || summary.theorems !== 2) throw new Error("Unexpected Lean summary");
    lean = { replayed: true, summary, durationMs: Date.now() - before, receipt: "centered-residue-lean-receipt.json", receiptSha256: hash(readFileSync(join(here, "centered-residue-lean-receipt.json"))) };
    console.log(JSON.stringify({ passed: "two Lean exports", durationMs: lean.durationMs }));
  }
  const receipt = {
    status: "passed", started, completed: new Date().toISOString(),
    scope: "Exact finite arithmetic, source/reference integrity, and the two local Lean exports if requested. The analytic distribution theorems and the all-width conditional theorem remain written proofs.",
    manifestSha256: hash(readFileSync(join(here, "source-manifest.json"))),
    filesHashChecked: manifest.files.length, checks: results, lean,
    exploratoryScoutsReplayed: false,
    scoutNote: "The bounded four-fiber searches and bounded basepoint search are archived with hashes; the complete 45-class optimum is replayed."
  };
  writeFileSync(join(here, "verification-receipt.json"), JSON.stringify(receipt, null, 2) + "\n");
  console.log(JSON.stringify({ status: receipt.status, exactPrograms: results.length, filesHashChecked: manifest.files.length, leanReplayed: lean.replayed }));
} finally {
  rmSync(temporary, { recursive: true, force: true });
}
