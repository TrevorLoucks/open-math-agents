import { readFileSync, writeFileSync } from 'node:fs';
import { join } from 'node:path';
const base = import.meta.dir;
const manifest = JSON.parse(readFileSync(join(base, 'certificate/interval-manifest.json'), 'utf8'));
const blocks: {index:number,start:number,size:number,stop:number}[] = manifest.blocks;
const full = readFileSync(join(base, 'OverlapDisproof.lean'), 'utf8');
const header = full.match(/^\/-\nCopyright[\s\S]*?-\/\n/)![0];
const rough = readFileSync(join(base, 'certificate/RoughPrime396.lean'), 'utf8')
  .replace(/\/-![\s\S]*?-\//g, '').split('\n')
  .filter(l => !/^import\s|^#print axioms\s/.test(l)).join('\n').trim();
const names = blocks.map(b => `large_${String(b.index).padStart(3, '0')}`);
function joinProof(ns:string[]):string {
  if(ns.length === 1) return ns[0];
  const mid = Math.floor(ns.length/2);
  return `(join_largePrimeWindow ${joinProof(ns.slice(0,mid))} ${joinProof(ns.slice(mid))})`;
}
function wrap(s:string):string {
  const out:string[]=[]; let line='  ';
  for(const word of s.split(' ')) {
    if(line.length+word.length+1>98){out.push(line);line='  ';}
    line+=(line.trim()?' ':'')+word;
  }
  out.push(line); return out.join('\n');
}
const individual = blocks.map((b,i) => `private theorem ${names[i]} : LargePrimeWindow ${b.start} ${b.stop} :=
  largePrimeWindow_of_covered (start := ${b.start}) (size := ${b.size})
    (by decide) checked_${String(b.index).padStart(3,'0')}.checked`).join('\n\n');
const source = header + `import OverlapDisproof

/-!
Explicit consequences of the exact overlap certificate. No new enumeration is
performed: the existing 177 certificates provide every interval obstruction.
-/

${rough}

namespace Erdos396OverlapCompact
open Erdos396Overlap

${individual}

theorem large_prime_every_window : LargePrimeWindow 46268288 92536550 :=
${wrap(joinProof(names))}

theorem no_nine_359_smooth (n : ℕ) (hlo : 46268288 ≤ n) (hhi : n < 92536550) :
    ¬ (∀ i < 9, ∀ p : ℕ, p.Prime → p ∣ n-i → p ≤ 359) := by
  intro h
  obtain ⟨i, hi, p, hp, hlarge, hd⟩ := large_prime_every_window n hlo hhi
  have := h i hi p hp hd
  omega

noncomputable def evenWindows359 : Finset ℕ := by
  classical
  exact (Finset.Icc 46268288 92536549).filter
    (fun n => ∀ i < 9, i % 2 = 0 → Fits (n-i))

noncomputable def allWindows359 : Finset ℕ := by
  classical
  exact (Finset.Icc 46268288 92536549).filter (fun n => ∀ i < 9, Fits (n-i))

theorem even_count_positive : 0 < evenWindows359.card := by
  classical
  refine Finset.card_pos.mpr ⟨47334876, ?_⟩
  simp only [evenWindows359, Finset.mem_filter, Finset.mem_Icc]
  exact ⟨⟨by decide, by decide⟩, even_offsets⟩

theorem all_count_zero : allWindows359.card = 0 := by
  classical
  apply Finset.card_eq_zero.mpr
  apply Finset.eq_empty_iff_forall_notMem.mpr
  intro n hn
  simp only [allWindows359, Finset.mem_filter, Finset.mem_Icc] at hn
  obtain ⟨⟨hlo, hhi⟩, hfit⟩ := hn
  exact full_coverage n hlo (by omega) hfit

#print axioms large_prime_every_window
#print axioms no_nine_359_smooth
#print axioms even_count_positive
#print axioms all_count_zero

end Erdos396OverlapCompact
`;
const out = join(base, 'CertificateConsequences.lean');
writeFileSync(out,source);
console.log(JSON.stringify({output:out,bytes:Buffer.byteLength(source),blocks:blocks.length,
sha256:new Bun.CryptoHasher('sha256').update(source).digest('hex')},null,2));
