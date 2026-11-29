/-
Copyright 2026 The Formal Conjectures Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
import OverlapDisproof

/-!
Explicit consequences of the exact overlap certificate. No new enumeration is
performed: the existing 177 certificates provide every interval obstruction.
-/

namespace Erdos396OverlapCompact

open Erdos396Overlap

theorem rough_has_large_prime {q : ℕ} (hq : rough q) :
    ∃ p : ℕ, p.Prime ∧ 359 < p ∧ p ∣ q := by
  have hp : q.minFac.Prime := Nat.minFac_prime (by have := hq.1; omega)
  have hlarge : 359 < q.minFac := by
    by_contra h
    have hsmall : q.minFac ∣ smallFactorial :=
      Nat.dvd_factorial hp.pos (by omega)
    have hd := Nat.dvd_gcd (Nat.minFac_dvd q) hsmall
    rw [hq.2] at hd
    have hone := Nat.dvd_one.mp hd
    have hp2 := hp.two_le
    omega
  exact ⟨q.minFac, hp, hlarge, Nat.minFac_dvd q⟩

def LargePrimeWindow (start stop : ℕ) : Prop :=
  ∀ n : ℕ, start ≤ n → n < stop →
    ∃ i : ℕ, i < 9 ∧ ∃ p : ℕ, p.Prime ∧ 359 < p ∧ p ∣ n-i

theorem largePrimeWindow_of_covered {start size : ℕ} {primes rows : List ℕ}
    (hstart : 8 ≤ start) (h : Covered start size primes rows) :
    LargePrimeWindow start (start + size) := by
  intro n hnlo hnhi
  obtain ⟨i, hi, q, hq, hdiv⟩ := covered_obstruction hstart h hnlo hnhi
  obtain ⟨p, hp, hlarge, hpq⟩ := rough_has_large_prime hq
  exact ⟨i, hi, p, hp, hlarge, hpq.trans hdiv⟩

theorem join_largePrimeWindow {a b c : ℕ} (left : LargePrimeWindow a b)
    (right : LargePrimeWindow b c) : LargePrimeWindow a c := by
  intro n hlo hhi
  by_cases h : n < b
  · exact left n hlo h
  · exact right n (by omega) hhi

end Erdos396OverlapCompact

namespace Erdos396OverlapCompact
open Erdos396Overlap

private theorem large_000 : LargePrimeWindow 46268288 46530432 :=
  largePrimeWindow_of_covered (start := 46268288) (size := 262144)
    (by decide) checked_000.checked

private theorem large_001 : LargePrimeWindow 46530432 46792576 :=
  largePrimeWindow_of_covered (start := 46530432) (size := 262144)
    (by decide) checked_001.checked

private theorem large_002 : LargePrimeWindow 46792576 47054720 :=
  largePrimeWindow_of_covered (start := 46792576) (size := 262144)
    (by decide) checked_002.checked

private theorem large_003 : LargePrimeWindow 47054720 47316864 :=
  largePrimeWindow_of_covered (start := 47054720) (size := 262144)
    (by decide) checked_003.checked

private theorem large_004 : LargePrimeWindow 47316864 47579008 :=
  largePrimeWindow_of_covered (start := 47316864) (size := 262144)
    (by decide) checked_004.checked

private theorem large_005 : LargePrimeWindow 47579008 47841152 :=
  largePrimeWindow_of_covered (start := 47579008) (size := 262144)
    (by decide) checked_005.checked

private theorem large_006 : LargePrimeWindow 47841152 48103296 :=
  largePrimeWindow_of_covered (start := 47841152) (size := 262144)
    (by decide) checked_006.checked

private theorem large_007 : LargePrimeWindow 48103296 48365440 :=
  largePrimeWindow_of_covered (start := 48103296) (size := 262144)
    (by decide) checked_007.checked

private theorem large_008 : LargePrimeWindow 48365440 48627584 :=
  largePrimeWindow_of_covered (start := 48365440) (size := 262144)
    (by decide) checked_008.checked

private theorem large_009 : LargePrimeWindow 48627584 48889728 :=
  largePrimeWindow_of_covered (start := 48627584) (size := 262144)
    (by decide) checked_009.checked

private theorem large_010 : LargePrimeWindow 48889728 49151872 :=
  largePrimeWindow_of_covered (start := 48889728) (size := 262144)
    (by decide) checked_010.checked

private theorem large_011 : LargePrimeWindow 49151872 49414016 :=
  largePrimeWindow_of_covered (start := 49151872) (size := 262144)
    (by decide) checked_011.checked

private theorem large_012 : LargePrimeWindow 49414016 49676160 :=
  largePrimeWindow_of_covered (start := 49414016) (size := 262144)
    (by decide) checked_012.checked

private theorem large_013 : LargePrimeWindow 49676160 49938304 :=
  largePrimeWindow_of_covered (start := 49676160) (size := 262144)
    (by decide) checked_013.checked

private theorem large_014 : LargePrimeWindow 49938304 50200448 :=
  largePrimeWindow_of_covered (start := 49938304) (size := 262144)
    (by decide) checked_014.checked

private theorem large_015 : LargePrimeWindow 50200448 50462592 :=
  largePrimeWindow_of_covered (start := 50200448) (size := 262144)
    (by decide) checked_015.checked

private theorem large_016 : LargePrimeWindow 50462592 50724736 :=
  largePrimeWindow_of_covered (start := 50462592) (size := 262144)
    (by decide) checked_016.checked

private theorem large_017 : LargePrimeWindow 50724736 50986880 :=
  largePrimeWindow_of_covered (start := 50724736) (size := 262144)
    (by decide) checked_017.checked

private theorem large_018 : LargePrimeWindow 50986880 51249024 :=
  largePrimeWindow_of_covered (start := 50986880) (size := 262144)
    (by decide) checked_018.checked

private theorem large_019 : LargePrimeWindow 51249024 51511168 :=
  largePrimeWindow_of_covered (start := 51249024) (size := 262144)
    (by decide) checked_019.checked

private theorem large_020 : LargePrimeWindow 51511168 51773312 :=
  largePrimeWindow_of_covered (start := 51511168) (size := 262144)
    (by decide) checked_020.checked

private theorem large_021 : LargePrimeWindow 51773312 52035456 :=
  largePrimeWindow_of_covered (start := 51773312) (size := 262144)
    (by decide) checked_021.checked

private theorem large_022 : LargePrimeWindow 52035456 52297600 :=
  largePrimeWindow_of_covered (start := 52035456) (size := 262144)
    (by decide) checked_022.checked

private theorem large_023 : LargePrimeWindow 52297600 52559744 :=
  largePrimeWindow_of_covered (start := 52297600) (size := 262144)
    (by decide) checked_023.checked

private theorem large_024 : LargePrimeWindow 52559744 52821888 :=
  largePrimeWindow_of_covered (start := 52559744) (size := 262144)
    (by decide) checked_024.checked

private theorem large_025 : LargePrimeWindow 52821888 53084032 :=
  largePrimeWindow_of_covered (start := 52821888) (size := 262144)
    (by decide) checked_025.checked

private theorem large_026 : LargePrimeWindow 53084032 53346176 :=
  largePrimeWindow_of_covered (start := 53084032) (size := 262144)
    (by decide) checked_026.checked

private theorem large_027 : LargePrimeWindow 53346176 53608320 :=
  largePrimeWindow_of_covered (start := 53346176) (size := 262144)
    (by decide) checked_027.checked

private theorem large_028 : LargePrimeWindow 53608320 53870464 :=
  largePrimeWindow_of_covered (start := 53608320) (size := 262144)
    (by decide) checked_028.checked

private theorem large_029 : LargePrimeWindow 53870464 54132608 :=
  largePrimeWindow_of_covered (start := 53870464) (size := 262144)
    (by decide) checked_029.checked

private theorem large_030 : LargePrimeWindow 54132608 54394752 :=
  largePrimeWindow_of_covered (start := 54132608) (size := 262144)
    (by decide) checked_030.checked

private theorem large_031 : LargePrimeWindow 54394752 54656896 :=
  largePrimeWindow_of_covered (start := 54394752) (size := 262144)
    (by decide) checked_031.checked

private theorem large_032 : LargePrimeWindow 54656896 54919040 :=
  largePrimeWindow_of_covered (start := 54656896) (size := 262144)
    (by decide) checked_032.checked

private theorem large_033 : LargePrimeWindow 54919040 55181184 :=
  largePrimeWindow_of_covered (start := 54919040) (size := 262144)
    (by decide) checked_033.checked

private theorem large_034 : LargePrimeWindow 55181184 55443328 :=
  largePrimeWindow_of_covered (start := 55181184) (size := 262144)
    (by decide) checked_034.checked

private theorem large_035 : LargePrimeWindow 55443328 55705472 :=
  largePrimeWindow_of_covered (start := 55443328) (size := 262144)
    (by decide) checked_035.checked

private theorem large_036 : LargePrimeWindow 55705472 55967616 :=
  largePrimeWindow_of_covered (start := 55705472) (size := 262144)
    (by decide) checked_036.checked

private theorem large_037 : LargePrimeWindow 55967616 56229760 :=
  largePrimeWindow_of_covered (start := 55967616) (size := 262144)
    (by decide) checked_037.checked

private theorem large_038 : LargePrimeWindow 56229760 56491904 :=
  largePrimeWindow_of_covered (start := 56229760) (size := 262144)
    (by decide) checked_038.checked

private theorem large_039 : LargePrimeWindow 56491904 56754048 :=
  largePrimeWindow_of_covered (start := 56491904) (size := 262144)
    (by decide) checked_039.checked

private theorem large_040 : LargePrimeWindow 56754048 57016192 :=
  largePrimeWindow_of_covered (start := 56754048) (size := 262144)
    (by decide) checked_040.checked

private theorem large_041 : LargePrimeWindow 57016192 57278336 :=
  largePrimeWindow_of_covered (start := 57016192) (size := 262144)
    (by decide) checked_041.checked

private theorem large_042 : LargePrimeWindow 57278336 57540480 :=
  largePrimeWindow_of_covered (start := 57278336) (size := 262144)
    (by decide) checked_042.checked

private theorem large_043 : LargePrimeWindow 57540480 57802624 :=
  largePrimeWindow_of_covered (start := 57540480) (size := 262144)
    (by decide) checked_043.checked

private theorem large_044 : LargePrimeWindow 57802624 58064768 :=
  largePrimeWindow_of_covered (start := 57802624) (size := 262144)
    (by decide) checked_044.checked

private theorem large_045 : LargePrimeWindow 58064768 58326912 :=
  largePrimeWindow_of_covered (start := 58064768) (size := 262144)
    (by decide) checked_045.checked

private theorem large_046 : LargePrimeWindow 58326912 58589056 :=
  largePrimeWindow_of_covered (start := 58326912) (size := 262144)
    (by decide) checked_046.checked

private theorem large_047 : LargePrimeWindow 58589056 58851200 :=
  largePrimeWindow_of_covered (start := 58589056) (size := 262144)
    (by decide) checked_047.checked

private theorem large_048 : LargePrimeWindow 58851200 59113344 :=
  largePrimeWindow_of_covered (start := 58851200) (size := 262144)
    (by decide) checked_048.checked

private theorem large_049 : LargePrimeWindow 59113344 59375488 :=
  largePrimeWindow_of_covered (start := 59113344) (size := 262144)
    (by decide) checked_049.checked

private theorem large_050 : LargePrimeWindow 59375488 59637632 :=
  largePrimeWindow_of_covered (start := 59375488) (size := 262144)
    (by decide) checked_050.checked

private theorem large_051 : LargePrimeWindow 59637632 59899776 :=
  largePrimeWindow_of_covered (start := 59637632) (size := 262144)
    (by decide) checked_051.checked

private theorem large_052 : LargePrimeWindow 59899776 60161920 :=
  largePrimeWindow_of_covered (start := 59899776) (size := 262144)
    (by decide) checked_052.checked

private theorem large_053 : LargePrimeWindow 60161920 60424064 :=
  largePrimeWindow_of_covered (start := 60161920) (size := 262144)
    (by decide) checked_053.checked

private theorem large_054 : LargePrimeWindow 60424064 60686208 :=
  largePrimeWindow_of_covered (start := 60424064) (size := 262144)
    (by decide) checked_054.checked

private theorem large_055 : LargePrimeWindow 60686208 60948352 :=
  largePrimeWindow_of_covered (start := 60686208) (size := 262144)
    (by decide) checked_055.checked

private theorem large_056 : LargePrimeWindow 60948352 61210496 :=
  largePrimeWindow_of_covered (start := 60948352) (size := 262144)
    (by decide) checked_056.checked

private theorem large_057 : LargePrimeWindow 61210496 61472640 :=
  largePrimeWindow_of_covered (start := 61210496) (size := 262144)
    (by decide) checked_057.checked

private theorem large_058 : LargePrimeWindow 61472640 61734784 :=
  largePrimeWindow_of_covered (start := 61472640) (size := 262144)
    (by decide) checked_058.checked

private theorem large_059 : LargePrimeWindow 61734784 61996928 :=
  largePrimeWindow_of_covered (start := 61734784) (size := 262144)
    (by decide) checked_059.checked

private theorem large_060 : LargePrimeWindow 61996928 62259072 :=
  largePrimeWindow_of_covered (start := 61996928) (size := 262144)
    (by decide) checked_060.checked

private theorem large_061 : LargePrimeWindow 62259072 62521216 :=
  largePrimeWindow_of_covered (start := 62259072) (size := 262144)
    (by decide) checked_061.checked

private theorem large_062 : LargePrimeWindow 62521216 62783360 :=
  largePrimeWindow_of_covered (start := 62521216) (size := 262144)
    (by decide) checked_062.checked

private theorem large_063 : LargePrimeWindow 62783360 63045504 :=
  largePrimeWindow_of_covered (start := 62783360) (size := 262144)
    (by decide) checked_063.checked

private theorem large_064 : LargePrimeWindow 63045504 63307648 :=
  largePrimeWindow_of_covered (start := 63045504) (size := 262144)
    (by decide) checked_064.checked

private theorem large_065 : LargePrimeWindow 63307648 63569792 :=
  largePrimeWindow_of_covered (start := 63307648) (size := 262144)
    (by decide) checked_065.checked

private theorem large_066 : LargePrimeWindow 63569792 63831936 :=
  largePrimeWindow_of_covered (start := 63569792) (size := 262144)
    (by decide) checked_066.checked

private theorem large_067 : LargePrimeWindow 63831936 64094080 :=
  largePrimeWindow_of_covered (start := 63831936) (size := 262144)
    (by decide) checked_067.checked

private theorem large_068 : LargePrimeWindow 64094080 64356224 :=
  largePrimeWindow_of_covered (start := 64094080) (size := 262144)
    (by decide) checked_068.checked

private theorem large_069 : LargePrimeWindow 64356224 64618368 :=
  largePrimeWindow_of_covered (start := 64356224) (size := 262144)
    (by decide) checked_069.checked

private theorem large_070 : LargePrimeWindow 64618368 64880512 :=
  largePrimeWindow_of_covered (start := 64618368) (size := 262144)
    (by decide) checked_070.checked

private theorem large_071 : LargePrimeWindow 64880512 65142656 :=
  largePrimeWindow_of_covered (start := 64880512) (size := 262144)
    (by decide) checked_071.checked

private theorem large_072 : LargePrimeWindow 65142656 65404800 :=
  largePrimeWindow_of_covered (start := 65142656) (size := 262144)
    (by decide) checked_072.checked

private theorem large_073 : LargePrimeWindow 65404800 65666944 :=
  largePrimeWindow_of_covered (start := 65404800) (size := 262144)
    (by decide) checked_073.checked

private theorem large_074 : LargePrimeWindow 65666944 65929088 :=
  largePrimeWindow_of_covered (start := 65666944) (size := 262144)
    (by decide) checked_074.checked

private theorem large_075 : LargePrimeWindow 65929088 66191232 :=
  largePrimeWindow_of_covered (start := 65929088) (size := 262144)
    (by decide) checked_075.checked

private theorem large_076 : LargePrimeWindow 66191232 66453376 :=
  largePrimeWindow_of_covered (start := 66191232) (size := 262144)
    (by decide) checked_076.checked

private theorem large_077 : LargePrimeWindow 66453376 66715520 :=
  largePrimeWindow_of_covered (start := 66453376) (size := 262144)
    (by decide) checked_077.checked

private theorem large_078 : LargePrimeWindow 66715520 66977664 :=
  largePrimeWindow_of_covered (start := 66715520) (size := 262144)
    (by decide) checked_078.checked

private theorem large_079 : LargePrimeWindow 66977664 67239808 :=
  largePrimeWindow_of_covered (start := 66977664) (size := 262144)
    (by decide) checked_079.checked

private theorem large_080 : LargePrimeWindow 67239808 67501952 :=
  largePrimeWindow_of_covered (start := 67239808) (size := 262144)
    (by decide) checked_080.checked

private theorem large_081 : LargePrimeWindow 67501952 67764096 :=
  largePrimeWindow_of_covered (start := 67501952) (size := 262144)
    (by decide) checked_081.checked

private theorem large_082 : LargePrimeWindow 67764096 68026240 :=
  largePrimeWindow_of_covered (start := 67764096) (size := 262144)
    (by decide) checked_082.checked

private theorem large_083 : LargePrimeWindow 68026240 68288384 :=
  largePrimeWindow_of_covered (start := 68026240) (size := 262144)
    (by decide) checked_083.checked

private theorem large_084 : LargePrimeWindow 68288384 68550528 :=
  largePrimeWindow_of_covered (start := 68288384) (size := 262144)
    (by decide) checked_084.checked

private theorem large_085 : LargePrimeWindow 68550528 68812672 :=
  largePrimeWindow_of_covered (start := 68550528) (size := 262144)
    (by decide) checked_085.checked

private theorem large_086 : LargePrimeWindow 68812672 69074816 :=
  largePrimeWindow_of_covered (start := 68812672) (size := 262144)
    (by decide) checked_086.checked

private theorem large_087 : LargePrimeWindow 69074816 69336960 :=
  largePrimeWindow_of_covered (start := 69074816) (size := 262144)
    (by decide) checked_087.checked

private theorem large_088 : LargePrimeWindow 69336960 69599104 :=
  largePrimeWindow_of_covered (start := 69336960) (size := 262144)
    (by decide) checked_088.checked

private theorem large_089 : LargePrimeWindow 69599104 69861248 :=
  largePrimeWindow_of_covered (start := 69599104) (size := 262144)
    (by decide) checked_089.checked

private theorem large_090 : LargePrimeWindow 69861248 70123392 :=
  largePrimeWindow_of_covered (start := 69861248) (size := 262144)
    (by decide) checked_090.checked

private theorem large_091 : LargePrimeWindow 70123392 70385536 :=
  largePrimeWindow_of_covered (start := 70123392) (size := 262144)
    (by decide) checked_091.checked

private theorem large_092 : LargePrimeWindow 70385536 70647680 :=
  largePrimeWindow_of_covered (start := 70385536) (size := 262144)
    (by decide) checked_092.checked

private theorem large_093 : LargePrimeWindow 70647680 70909824 :=
  largePrimeWindow_of_covered (start := 70647680) (size := 262144)
    (by decide) checked_093.checked

private theorem large_094 : LargePrimeWindow 70909824 71171968 :=
  largePrimeWindow_of_covered (start := 70909824) (size := 262144)
    (by decide) checked_094.checked

private theorem large_095 : LargePrimeWindow 71171968 71434112 :=
  largePrimeWindow_of_covered (start := 71171968) (size := 262144)
    (by decide) checked_095.checked

private theorem large_096 : LargePrimeWindow 71434112 71696256 :=
  largePrimeWindow_of_covered (start := 71434112) (size := 262144)
    (by decide) checked_096.checked

private theorem large_097 : LargePrimeWindow 71696256 71958400 :=
  largePrimeWindow_of_covered (start := 71696256) (size := 262144)
    (by decide) checked_097.checked

private theorem large_098 : LargePrimeWindow 71958400 72220544 :=
  largePrimeWindow_of_covered (start := 71958400) (size := 262144)
    (by decide) checked_098.checked

private theorem large_099 : LargePrimeWindow 72220544 72482688 :=
  largePrimeWindow_of_covered (start := 72220544) (size := 262144)
    (by decide) checked_099.checked

private theorem large_100 : LargePrimeWindow 72482688 72744832 :=
  largePrimeWindow_of_covered (start := 72482688) (size := 262144)
    (by decide) checked_100.checked

private theorem large_101 : LargePrimeWindow 72744832 73006976 :=
  largePrimeWindow_of_covered (start := 72744832) (size := 262144)
    (by decide) checked_101.checked

private theorem large_102 : LargePrimeWindow 73006976 73269120 :=
  largePrimeWindow_of_covered (start := 73006976) (size := 262144)
    (by decide) checked_102.checked

private theorem large_103 : LargePrimeWindow 73269120 73531264 :=
  largePrimeWindow_of_covered (start := 73269120) (size := 262144)
    (by decide) checked_103.checked

private theorem large_104 : LargePrimeWindow 73531264 73793408 :=
  largePrimeWindow_of_covered (start := 73531264) (size := 262144)
    (by decide) checked_104.checked

private theorem large_105 : LargePrimeWindow 73793408 74055552 :=
  largePrimeWindow_of_covered (start := 73793408) (size := 262144)
    (by decide) checked_105.checked

private theorem large_106 : LargePrimeWindow 74055552 74317696 :=
  largePrimeWindow_of_covered (start := 74055552) (size := 262144)
    (by decide) checked_106.checked

private theorem large_107 : LargePrimeWindow 74317696 74579840 :=
  largePrimeWindow_of_covered (start := 74317696) (size := 262144)
    (by decide) checked_107.checked

private theorem large_108 : LargePrimeWindow 74579840 74841984 :=
  largePrimeWindow_of_covered (start := 74579840) (size := 262144)
    (by decide) checked_108.checked

private theorem large_109 : LargePrimeWindow 74841984 75104128 :=
  largePrimeWindow_of_covered (start := 74841984) (size := 262144)
    (by decide) checked_109.checked

private theorem large_110 : LargePrimeWindow 75104128 75366272 :=
  largePrimeWindow_of_covered (start := 75104128) (size := 262144)
    (by decide) checked_110.checked

private theorem large_111 : LargePrimeWindow 75366272 75628416 :=
  largePrimeWindow_of_covered (start := 75366272) (size := 262144)
    (by decide) checked_111.checked

private theorem large_112 : LargePrimeWindow 75628416 75890560 :=
  largePrimeWindow_of_covered (start := 75628416) (size := 262144)
    (by decide) checked_112.checked

private theorem large_113 : LargePrimeWindow 75890560 76152704 :=
  largePrimeWindow_of_covered (start := 75890560) (size := 262144)
    (by decide) checked_113.checked

private theorem large_114 : LargePrimeWindow 76152704 76414848 :=
  largePrimeWindow_of_covered (start := 76152704) (size := 262144)
    (by decide) checked_114.checked

private theorem large_115 : LargePrimeWindow 76414848 76676992 :=
  largePrimeWindow_of_covered (start := 76414848) (size := 262144)
    (by decide) checked_115.checked

private theorem large_116 : LargePrimeWindow 76676992 76939136 :=
  largePrimeWindow_of_covered (start := 76676992) (size := 262144)
    (by decide) checked_116.checked

private theorem large_117 : LargePrimeWindow 76939136 77201280 :=
  largePrimeWindow_of_covered (start := 76939136) (size := 262144)
    (by decide) checked_117.checked

private theorem large_118 : LargePrimeWindow 77201280 77463424 :=
  largePrimeWindow_of_covered (start := 77201280) (size := 262144)
    (by decide) checked_118.checked

private theorem large_119 : LargePrimeWindow 77463424 77725568 :=
  largePrimeWindow_of_covered (start := 77463424) (size := 262144)
    (by decide) checked_119.checked

private theorem large_120 : LargePrimeWindow 77725568 77987712 :=
  largePrimeWindow_of_covered (start := 77725568) (size := 262144)
    (by decide) checked_120.checked

private theorem large_121 : LargePrimeWindow 77987712 78249856 :=
  largePrimeWindow_of_covered (start := 77987712) (size := 262144)
    (by decide) checked_121.checked

private theorem large_122 : LargePrimeWindow 78249856 78512000 :=
  largePrimeWindow_of_covered (start := 78249856) (size := 262144)
    (by decide) checked_122.checked

private theorem large_123 : LargePrimeWindow 78512000 78774144 :=
  largePrimeWindow_of_covered (start := 78512000) (size := 262144)
    (by decide) checked_123.checked

private theorem large_124 : LargePrimeWindow 78774144 79036288 :=
  largePrimeWindow_of_covered (start := 78774144) (size := 262144)
    (by decide) checked_124.checked

private theorem large_125 : LargePrimeWindow 79036288 79298432 :=
  largePrimeWindow_of_covered (start := 79036288) (size := 262144)
    (by decide) checked_125.checked

private theorem large_126 : LargePrimeWindow 79298432 79560576 :=
  largePrimeWindow_of_covered (start := 79298432) (size := 262144)
    (by decide) checked_126.checked

private theorem large_127 : LargePrimeWindow 79560576 79822720 :=
  largePrimeWindow_of_covered (start := 79560576) (size := 262144)
    (by decide) checked_127.checked

private theorem large_128 : LargePrimeWindow 79822720 80084864 :=
  largePrimeWindow_of_covered (start := 79822720) (size := 262144)
    (by decide) checked_128.checked

private theorem large_129 : LargePrimeWindow 80084864 80347008 :=
  largePrimeWindow_of_covered (start := 80084864) (size := 262144)
    (by decide) checked_129.checked

private theorem large_130 : LargePrimeWindow 80347008 80609152 :=
  largePrimeWindow_of_covered (start := 80347008) (size := 262144)
    (by decide) checked_130.checked

private theorem large_131 : LargePrimeWindow 80609152 80871296 :=
  largePrimeWindow_of_covered (start := 80609152) (size := 262144)
    (by decide) checked_131.checked

private theorem large_132 : LargePrimeWindow 80871296 81133440 :=
  largePrimeWindow_of_covered (start := 80871296) (size := 262144)
    (by decide) checked_132.checked

private theorem large_133 : LargePrimeWindow 81133440 81395584 :=
  largePrimeWindow_of_covered (start := 81133440) (size := 262144)
    (by decide) checked_133.checked

private theorem large_134 : LargePrimeWindow 81395584 81657728 :=
  largePrimeWindow_of_covered (start := 81395584) (size := 262144)
    (by decide) checked_134.checked

private theorem large_135 : LargePrimeWindow 81657728 81919872 :=
  largePrimeWindow_of_covered (start := 81657728) (size := 262144)
    (by decide) checked_135.checked

private theorem large_136 : LargePrimeWindow 81919872 82182016 :=
  largePrimeWindow_of_covered (start := 81919872) (size := 262144)
    (by decide) checked_136.checked

private theorem large_137 : LargePrimeWindow 82182016 82444160 :=
  largePrimeWindow_of_covered (start := 82182016) (size := 262144)
    (by decide) checked_137.checked

private theorem large_138 : LargePrimeWindow 82444160 82706304 :=
  largePrimeWindow_of_covered (start := 82444160) (size := 262144)
    (by decide) checked_138.checked

private theorem large_139 : LargePrimeWindow 82706304 82968448 :=
  largePrimeWindow_of_covered (start := 82706304) (size := 262144)
    (by decide) checked_139.checked

private theorem large_140 : LargePrimeWindow 82968448 83230592 :=
  largePrimeWindow_of_covered (start := 82968448) (size := 262144)
    (by decide) checked_140.checked

private theorem large_141 : LargePrimeWindow 83230592 83492736 :=
  largePrimeWindow_of_covered (start := 83230592) (size := 262144)
    (by decide) checked_141.checked

private theorem large_142 : LargePrimeWindow 83492736 83754880 :=
  largePrimeWindow_of_covered (start := 83492736) (size := 262144)
    (by decide) checked_142.checked

private theorem large_143 : LargePrimeWindow 83754880 84017024 :=
  largePrimeWindow_of_covered (start := 83754880) (size := 262144)
    (by decide) checked_143.checked

private theorem large_144 : LargePrimeWindow 84017024 84279168 :=
  largePrimeWindow_of_covered (start := 84017024) (size := 262144)
    (by decide) checked_144.checked

private theorem large_145 : LargePrimeWindow 84279168 84541312 :=
  largePrimeWindow_of_covered (start := 84279168) (size := 262144)
    (by decide) checked_145.checked

private theorem large_146 : LargePrimeWindow 84541312 84803456 :=
  largePrimeWindow_of_covered (start := 84541312) (size := 262144)
    (by decide) checked_146.checked

private theorem large_147 : LargePrimeWindow 84803456 85065600 :=
  largePrimeWindow_of_covered (start := 84803456) (size := 262144)
    (by decide) checked_147.checked

private theorem large_148 : LargePrimeWindow 85065600 85327744 :=
  largePrimeWindow_of_covered (start := 85065600) (size := 262144)
    (by decide) checked_148.checked

private theorem large_149 : LargePrimeWindow 85327744 85589888 :=
  largePrimeWindow_of_covered (start := 85327744) (size := 262144)
    (by decide) checked_149.checked

private theorem large_150 : LargePrimeWindow 85589888 85852032 :=
  largePrimeWindow_of_covered (start := 85589888) (size := 262144)
    (by decide) checked_150.checked

private theorem large_151 : LargePrimeWindow 85852032 86114176 :=
  largePrimeWindow_of_covered (start := 85852032) (size := 262144)
    (by decide) checked_151.checked

private theorem large_152 : LargePrimeWindow 86114176 86376320 :=
  largePrimeWindow_of_covered (start := 86114176) (size := 262144)
    (by decide) checked_152.checked

private theorem large_153 : LargePrimeWindow 86376320 86638464 :=
  largePrimeWindow_of_covered (start := 86376320) (size := 262144)
    (by decide) checked_153.checked

private theorem large_154 : LargePrimeWindow 86638464 86900608 :=
  largePrimeWindow_of_covered (start := 86638464) (size := 262144)
    (by decide) checked_154.checked

private theorem large_155 : LargePrimeWindow 86900608 87162752 :=
  largePrimeWindow_of_covered (start := 86900608) (size := 262144)
    (by decide) checked_155.checked

private theorem large_156 : LargePrimeWindow 87162752 87424896 :=
  largePrimeWindow_of_covered (start := 87162752) (size := 262144)
    (by decide) checked_156.checked

private theorem large_157 : LargePrimeWindow 87424896 87687040 :=
  largePrimeWindow_of_covered (start := 87424896) (size := 262144)
    (by decide) checked_157.checked

private theorem large_158 : LargePrimeWindow 87687040 87949184 :=
  largePrimeWindow_of_covered (start := 87687040) (size := 262144)
    (by decide) checked_158.checked

private theorem large_159 : LargePrimeWindow 87949184 88211328 :=
  largePrimeWindow_of_covered (start := 87949184) (size := 262144)
    (by decide) checked_159.checked

private theorem large_160 : LargePrimeWindow 88211328 88473472 :=
  largePrimeWindow_of_covered (start := 88211328) (size := 262144)
    (by decide) checked_160.checked

private theorem large_161 : LargePrimeWindow 88473472 88735616 :=
  largePrimeWindow_of_covered (start := 88473472) (size := 262144)
    (by decide) checked_161.checked

private theorem large_162 : LargePrimeWindow 88735616 88997760 :=
  largePrimeWindow_of_covered (start := 88735616) (size := 262144)
    (by decide) checked_162.checked

private theorem large_163 : LargePrimeWindow 88997760 89259904 :=
  largePrimeWindow_of_covered (start := 88997760) (size := 262144)
    (by decide) checked_163.checked

private theorem large_164 : LargePrimeWindow 89259904 89522048 :=
  largePrimeWindow_of_covered (start := 89259904) (size := 262144)
    (by decide) checked_164.checked

private theorem large_165 : LargePrimeWindow 89522048 89784192 :=
  largePrimeWindow_of_covered (start := 89522048) (size := 262144)
    (by decide) checked_165.checked

private theorem large_166 : LargePrimeWindow 89784192 90046336 :=
  largePrimeWindow_of_covered (start := 89784192) (size := 262144)
    (by decide) checked_166.checked

private theorem large_167 : LargePrimeWindow 90046336 90308480 :=
  largePrimeWindow_of_covered (start := 90046336) (size := 262144)
    (by decide) checked_167.checked

private theorem large_168 : LargePrimeWindow 90308480 90570624 :=
  largePrimeWindow_of_covered (start := 90308480) (size := 262144)
    (by decide) checked_168.checked

private theorem large_169 : LargePrimeWindow 90570624 90832768 :=
  largePrimeWindow_of_covered (start := 90570624) (size := 262144)
    (by decide) checked_169.checked

private theorem large_170 : LargePrimeWindow 90832768 91094912 :=
  largePrimeWindow_of_covered (start := 90832768) (size := 262144)
    (by decide) checked_170.checked

private theorem large_171 : LargePrimeWindow 91094912 91357056 :=
  largePrimeWindow_of_covered (start := 91094912) (size := 262144)
    (by decide) checked_171.checked

private theorem large_172 : LargePrimeWindow 91357056 91619200 :=
  largePrimeWindow_of_covered (start := 91357056) (size := 262144)
    (by decide) checked_172.checked

private theorem large_173 : LargePrimeWindow 91619200 91881344 :=
  largePrimeWindow_of_covered (start := 91619200) (size := 262144)
    (by decide) checked_173.checked

private theorem large_174 : LargePrimeWindow 91881344 92143488 :=
  largePrimeWindow_of_covered (start := 91881344) (size := 262144)
    (by decide) checked_174.checked

private theorem large_175 : LargePrimeWindow 92143488 92405632 :=
  largePrimeWindow_of_covered (start := 92143488) (size := 262144)
    (by decide) checked_175.checked

private theorem large_176 : LargePrimeWindow 92405632 92536550 :=
  largePrimeWindow_of_covered (start := 92405632) (size := 130918)
    (by decide) checked_176.checked

theorem large_prime_every_window : LargePrimeWindow 46268288 92536550 :=
  (join_largePrimeWindow (join_largePrimeWindow (join_largePrimeWindow (join_largePrimeWindow
  (join_largePrimeWindow (join_largePrimeWindow (join_largePrimeWindow large_000 large_001)
  (join_largePrimeWindow large_002 (join_largePrimeWindow large_003 large_004)))
  (join_largePrimeWindow (join_largePrimeWindow large_005 (join_largePrimeWindow large_006
  large_007)) (join_largePrimeWindow large_008 (join_largePrimeWindow large_009 large_010))))
  (join_largePrimeWindow (join_largePrimeWindow (join_largePrimeWindow large_011 large_012)
  (join_largePrimeWindow large_013 (join_largePrimeWindow large_014 large_015)))
  (join_largePrimeWindow (join_largePrimeWindow large_016 (join_largePrimeWindow large_017
  large_018)) (join_largePrimeWindow large_019 (join_largePrimeWindow large_020 large_021)))))
  (join_largePrimeWindow (join_largePrimeWindow (join_largePrimeWindow (join_largePrimeWindow
  large_022 large_023) (join_largePrimeWindow large_024 (join_largePrimeWindow large_025
  large_026))) (join_largePrimeWindow (join_largePrimeWindow large_027 (join_largePrimeWindow
  large_028 large_029)) (join_largePrimeWindow large_030 (join_largePrimeWindow large_031
  large_032)))) (join_largePrimeWindow (join_largePrimeWindow (join_largePrimeWindow large_033
  large_034) (join_largePrimeWindow large_035 (join_largePrimeWindow large_036 large_037)))
  (join_largePrimeWindow (join_largePrimeWindow large_038 (join_largePrimeWindow large_039
  large_040)) (join_largePrimeWindow large_041 (join_largePrimeWindow large_042 large_043))))))
  (join_largePrimeWindow (join_largePrimeWindow (join_largePrimeWindow (join_largePrimeWindow
  (join_largePrimeWindow large_044 large_045) (join_largePrimeWindow large_046
  (join_largePrimeWindow large_047 large_048))) (join_largePrimeWindow (join_largePrimeWindow
  large_049 (join_largePrimeWindow large_050 large_051)) (join_largePrimeWindow large_052
  (join_largePrimeWindow large_053 large_054)))) (join_largePrimeWindow (join_largePrimeWindow
  (join_largePrimeWindow large_055 large_056) (join_largePrimeWindow large_057
  (join_largePrimeWindow large_058 large_059))) (join_largePrimeWindow (join_largePrimeWindow
  large_060 (join_largePrimeWindow large_061 large_062)) (join_largePrimeWindow large_063
  (join_largePrimeWindow large_064 large_065))))) (join_largePrimeWindow (join_largePrimeWindow
  (join_largePrimeWindow (join_largePrimeWindow large_066 large_067) (join_largePrimeWindow
  large_068 (join_largePrimeWindow large_069 large_070))) (join_largePrimeWindow
  (join_largePrimeWindow large_071 (join_largePrimeWindow large_072 large_073))
  (join_largePrimeWindow large_074 (join_largePrimeWindow large_075 large_076))))
  (join_largePrimeWindow (join_largePrimeWindow (join_largePrimeWindow large_077 large_078)
  (join_largePrimeWindow large_079 (join_largePrimeWindow large_080 large_081)))
  (join_largePrimeWindow (join_largePrimeWindow large_082 (join_largePrimeWindow large_083
  large_084)) (join_largePrimeWindow large_085 (join_largePrimeWindow large_086 large_087)))))))
  (join_largePrimeWindow (join_largePrimeWindow (join_largePrimeWindow (join_largePrimeWindow
  (join_largePrimeWindow (join_largePrimeWindow large_088 large_089) (join_largePrimeWindow
  large_090 (join_largePrimeWindow large_091 large_092))) (join_largePrimeWindow
  (join_largePrimeWindow large_093 (join_largePrimeWindow large_094 large_095))
  (join_largePrimeWindow large_096 (join_largePrimeWindow large_097 large_098))))
  (join_largePrimeWindow (join_largePrimeWindow (join_largePrimeWindow large_099 large_100)
  (join_largePrimeWindow large_101 (join_largePrimeWindow large_102 large_103)))
  (join_largePrimeWindow (join_largePrimeWindow large_104 (join_largePrimeWindow large_105
  large_106)) (join_largePrimeWindow large_107 (join_largePrimeWindow large_108 large_109)))))
  (join_largePrimeWindow (join_largePrimeWindow (join_largePrimeWindow (join_largePrimeWindow
  large_110 large_111) (join_largePrimeWindow large_112 (join_largePrimeWindow large_113
  large_114))) (join_largePrimeWindow (join_largePrimeWindow large_115 (join_largePrimeWindow
  large_116 large_117)) (join_largePrimeWindow large_118 (join_largePrimeWindow large_119
  large_120)))) (join_largePrimeWindow (join_largePrimeWindow (join_largePrimeWindow large_121
  large_122) (join_largePrimeWindow large_123 (join_largePrimeWindow large_124 large_125)))
  (join_largePrimeWindow (join_largePrimeWindow large_126 (join_largePrimeWindow large_127
  large_128)) (join_largePrimeWindow large_129 (join_largePrimeWindow large_130 large_131))))))
  (join_largePrimeWindow (join_largePrimeWindow (join_largePrimeWindow (join_largePrimeWindow
  (join_largePrimeWindow large_132 large_133) (join_largePrimeWindow large_134
  (join_largePrimeWindow large_135 large_136))) (join_largePrimeWindow (join_largePrimeWindow
  large_137 (join_largePrimeWindow large_138 large_139)) (join_largePrimeWindow large_140
  (join_largePrimeWindow large_141 large_142)))) (join_largePrimeWindow (join_largePrimeWindow
  (join_largePrimeWindow large_143 large_144) (join_largePrimeWindow large_145
  (join_largePrimeWindow large_146 large_147))) (join_largePrimeWindow (join_largePrimeWindow
  large_148 (join_largePrimeWindow large_149 large_150)) (join_largePrimeWindow large_151
  (join_largePrimeWindow large_152 large_153))))) (join_largePrimeWindow (join_largePrimeWindow
  (join_largePrimeWindow (join_largePrimeWindow large_154 large_155) (join_largePrimeWindow
  large_156 (join_largePrimeWindow large_157 large_158))) (join_largePrimeWindow
  (join_largePrimeWindow large_159 (join_largePrimeWindow large_160 large_161))
  (join_largePrimeWindow large_162 (join_largePrimeWindow large_163 large_164))))
  (join_largePrimeWindow (join_largePrimeWindow (join_largePrimeWindow large_165
  (join_largePrimeWindow large_166 large_167)) (join_largePrimeWindow large_168
  (join_largePrimeWindow large_169 large_170))) (join_largePrimeWindow (join_largePrimeWindow
  large_171 (join_largePrimeWindow large_172 large_173)) (join_largePrimeWindow large_174
  (join_largePrimeWindow large_175 large_176))))))))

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
