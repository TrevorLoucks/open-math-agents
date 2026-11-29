## Resource experiments and failures

The completed component run is recorded in `component-verification.json`; the independently checked single-file publication is recorded in `assembled-verification.json`. Earlier experimental receipts remain in the task workspace.

| Experiment | Observed outcome |
|---|---|
| Whole-range native smooth-number bitset | Completed in 41.4 seconds; no all-nine window. Computational evidence only. |
| Whole-range kernel bitset | Terminated with exit 143 under a 6 GiB scope; no formal result. |
| Geometric-mask kernel variant at 10 million bits | OOM at 6 GiB after 18.2 seconds. |
| One 524,288-endpoint block, generated offsets | Kernel checked in 12.2 seconds; cgroup peak 3,756,027,904 bytes. |
| Same block with greedy offset generation | Kernel checked in 10.3 seconds; peak 3,075,465,216 bytes. |
| Full 89-theorem file with default threading | OOM at 6 GiB after 48.7 seconds. |
| Five original blocks with one compiler thread | Kernel checked in 47.3 seconds; peak 5,862,666,240 bytes. |
| Five final synchronous blocks, default threading | Kernel checked in 23.8 seconds; peak 2,327,777,280 bytes; no pressure or OOM. |
| Complete 177-block exact-target refutation | Kernel checked in 799.828 seconds; peak 2,912,403,456 bytes; no pressure or OOM. |

Cgroup `memory.peak` is the memory-budget measurement. Process maximum RSS can count shared/file-mapped Lean libraries differently and is reported separately. The checking scope uses `MemoryMax=6G`, `MemorySwapMax=0`, and `OOMPolicy=continue`, so a failed Lean process can still produce a terminal resource receipt.

General forward bit-dilation lemmas in `FiniteWindowCertificateBits.lean` also compiled successfully. Their whole-range computational implementation was not resource-feasible and is not used by the final covering certificate.

The independent assembled run passed in 819.596 seconds with cgroup peak 2,940,399,616 bytes. An earlier launch used an insufficient 60-second gateway deadline and produced no complete proof result; its transient service was stopped. The successful run used a managed 35-minute deadline and an internal 30-minute Lean timeout.
