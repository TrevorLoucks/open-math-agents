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
import FiniteWindowCertificateCoverCompute
import OverlapSound
import OverlapExactBridge396

/-! Compact kernel covering certificate for the exact auxiliary overlap hypothesis. -/

namespace Erdos396OverlapCompact

open Erdos396Overlap

/-- A proof-valued field keeps each expensive check in a synchronous definition. -/
structure BlockCertificate (start size : ℕ) : Type where
  checked : Covered start size commonPrimes (generatedExtras start size)


set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_000 : BlockCertificate 46268288 262144 := ⟨by decide +kernel⟩

private theorem excludes_000 : NoFullWindow 46268288 46530432 :=
  noFullWindow_of_covered (start := 46268288) (size := 262144)
    (by decide) (by decide) checked_000.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_001 : BlockCertificate 46530432 262144 := ⟨by decide +kernel⟩

private theorem excludes_001 : NoFullWindow 46530432 46792576 :=
  noFullWindow_of_covered (start := 46530432) (size := 262144)
    (by decide) (by decide) checked_001.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_002 : BlockCertificate 46792576 262144 := ⟨by decide +kernel⟩

private theorem excludes_002 : NoFullWindow 46792576 47054720 :=
  noFullWindow_of_covered (start := 46792576) (size := 262144)
    (by decide) (by decide) checked_002.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_003 : BlockCertificate 47054720 262144 := ⟨by decide +kernel⟩

private theorem excludes_003 : NoFullWindow 47054720 47316864 :=
  noFullWindow_of_covered (start := 47054720) (size := 262144)
    (by decide) (by decide) checked_003.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_004 : BlockCertificate 47316864 262144 := ⟨by decide +kernel⟩

private theorem excludes_004 : NoFullWindow 47316864 47579008 :=
  noFullWindow_of_covered (start := 47316864) (size := 262144)
    (by decide) (by decide) checked_004.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_005 : BlockCertificate 47579008 262144 := ⟨by decide +kernel⟩

private theorem excludes_005 : NoFullWindow 47579008 47841152 :=
  noFullWindow_of_covered (start := 47579008) (size := 262144)
    (by decide) (by decide) checked_005.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_006 : BlockCertificate 47841152 262144 := ⟨by decide +kernel⟩

private theorem excludes_006 : NoFullWindow 47841152 48103296 :=
  noFullWindow_of_covered (start := 47841152) (size := 262144)
    (by decide) (by decide) checked_006.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_007 : BlockCertificate 48103296 262144 := ⟨by decide +kernel⟩

private theorem excludes_007 : NoFullWindow 48103296 48365440 :=
  noFullWindow_of_covered (start := 48103296) (size := 262144)
    (by decide) (by decide) checked_007.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_008 : BlockCertificate 48365440 262144 := ⟨by decide +kernel⟩

private theorem excludes_008 : NoFullWindow 48365440 48627584 :=
  noFullWindow_of_covered (start := 48365440) (size := 262144)
    (by decide) (by decide) checked_008.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_009 : BlockCertificate 48627584 262144 := ⟨by decide +kernel⟩

private theorem excludes_009 : NoFullWindow 48627584 48889728 :=
  noFullWindow_of_covered (start := 48627584) (size := 262144)
    (by decide) (by decide) checked_009.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_010 : BlockCertificate 48889728 262144 := ⟨by decide +kernel⟩

private theorem excludes_010 : NoFullWindow 48889728 49151872 :=
  noFullWindow_of_covered (start := 48889728) (size := 262144)
    (by decide) (by decide) checked_010.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_011 : BlockCertificate 49151872 262144 := ⟨by decide +kernel⟩

private theorem excludes_011 : NoFullWindow 49151872 49414016 :=
  noFullWindow_of_covered (start := 49151872) (size := 262144)
    (by decide) (by decide) checked_011.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_012 : BlockCertificate 49414016 262144 := ⟨by decide +kernel⟩

private theorem excludes_012 : NoFullWindow 49414016 49676160 :=
  noFullWindow_of_covered (start := 49414016) (size := 262144)
    (by decide) (by decide) checked_012.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_013 : BlockCertificate 49676160 262144 := ⟨by decide +kernel⟩

private theorem excludes_013 : NoFullWindow 49676160 49938304 :=
  noFullWindow_of_covered (start := 49676160) (size := 262144)
    (by decide) (by decide) checked_013.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_014 : BlockCertificate 49938304 262144 := ⟨by decide +kernel⟩

private theorem excludes_014 : NoFullWindow 49938304 50200448 :=
  noFullWindow_of_covered (start := 49938304) (size := 262144)
    (by decide) (by decide) checked_014.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_015 : BlockCertificate 50200448 262144 := ⟨by decide +kernel⟩

private theorem excludes_015 : NoFullWindow 50200448 50462592 :=
  noFullWindow_of_covered (start := 50200448) (size := 262144)
    (by decide) (by decide) checked_015.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_016 : BlockCertificate 50462592 262144 := ⟨by decide +kernel⟩

private theorem excludes_016 : NoFullWindow 50462592 50724736 :=
  noFullWindow_of_covered (start := 50462592) (size := 262144)
    (by decide) (by decide) checked_016.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_017 : BlockCertificate 50724736 262144 := ⟨by decide +kernel⟩

private theorem excludes_017 : NoFullWindow 50724736 50986880 :=
  noFullWindow_of_covered (start := 50724736) (size := 262144)
    (by decide) (by decide) checked_017.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_018 : BlockCertificate 50986880 262144 := ⟨by decide +kernel⟩

private theorem excludes_018 : NoFullWindow 50986880 51249024 :=
  noFullWindow_of_covered (start := 50986880) (size := 262144)
    (by decide) (by decide) checked_018.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_019 : BlockCertificate 51249024 262144 := ⟨by decide +kernel⟩

private theorem excludes_019 : NoFullWindow 51249024 51511168 :=
  noFullWindow_of_covered (start := 51249024) (size := 262144)
    (by decide) (by decide) checked_019.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_020 : BlockCertificate 51511168 262144 := ⟨by decide +kernel⟩

private theorem excludes_020 : NoFullWindow 51511168 51773312 :=
  noFullWindow_of_covered (start := 51511168) (size := 262144)
    (by decide) (by decide) checked_020.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_021 : BlockCertificate 51773312 262144 := ⟨by decide +kernel⟩

private theorem excludes_021 : NoFullWindow 51773312 52035456 :=
  noFullWindow_of_covered (start := 51773312) (size := 262144)
    (by decide) (by decide) checked_021.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_022 : BlockCertificate 52035456 262144 := ⟨by decide +kernel⟩

private theorem excludes_022 : NoFullWindow 52035456 52297600 :=
  noFullWindow_of_covered (start := 52035456) (size := 262144)
    (by decide) (by decide) checked_022.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_023 : BlockCertificate 52297600 262144 := ⟨by decide +kernel⟩

private theorem excludes_023 : NoFullWindow 52297600 52559744 :=
  noFullWindow_of_covered (start := 52297600) (size := 262144)
    (by decide) (by decide) checked_023.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_024 : BlockCertificate 52559744 262144 := ⟨by decide +kernel⟩

private theorem excludes_024 : NoFullWindow 52559744 52821888 :=
  noFullWindow_of_covered (start := 52559744) (size := 262144)
    (by decide) (by decide) checked_024.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_025 : BlockCertificate 52821888 262144 := ⟨by decide +kernel⟩

private theorem excludes_025 : NoFullWindow 52821888 53084032 :=
  noFullWindow_of_covered (start := 52821888) (size := 262144)
    (by decide) (by decide) checked_025.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_026 : BlockCertificate 53084032 262144 := ⟨by decide +kernel⟩

private theorem excludes_026 : NoFullWindow 53084032 53346176 :=
  noFullWindow_of_covered (start := 53084032) (size := 262144)
    (by decide) (by decide) checked_026.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_027 : BlockCertificate 53346176 262144 := ⟨by decide +kernel⟩

private theorem excludes_027 : NoFullWindow 53346176 53608320 :=
  noFullWindow_of_covered (start := 53346176) (size := 262144)
    (by decide) (by decide) checked_027.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_028 : BlockCertificate 53608320 262144 := ⟨by decide +kernel⟩

private theorem excludes_028 : NoFullWindow 53608320 53870464 :=
  noFullWindow_of_covered (start := 53608320) (size := 262144)
    (by decide) (by decide) checked_028.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_029 : BlockCertificate 53870464 262144 := ⟨by decide +kernel⟩

private theorem excludes_029 : NoFullWindow 53870464 54132608 :=
  noFullWindow_of_covered (start := 53870464) (size := 262144)
    (by decide) (by decide) checked_029.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_030 : BlockCertificate 54132608 262144 := ⟨by decide +kernel⟩

private theorem excludes_030 : NoFullWindow 54132608 54394752 :=
  noFullWindow_of_covered (start := 54132608) (size := 262144)
    (by decide) (by decide) checked_030.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_031 : BlockCertificate 54394752 262144 := ⟨by decide +kernel⟩

private theorem excludes_031 : NoFullWindow 54394752 54656896 :=
  noFullWindow_of_covered (start := 54394752) (size := 262144)
    (by decide) (by decide) checked_031.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_032 : BlockCertificate 54656896 262144 := ⟨by decide +kernel⟩

private theorem excludes_032 : NoFullWindow 54656896 54919040 :=
  noFullWindow_of_covered (start := 54656896) (size := 262144)
    (by decide) (by decide) checked_032.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_033 : BlockCertificate 54919040 262144 := ⟨by decide +kernel⟩

private theorem excludes_033 : NoFullWindow 54919040 55181184 :=
  noFullWindow_of_covered (start := 54919040) (size := 262144)
    (by decide) (by decide) checked_033.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_034 : BlockCertificate 55181184 262144 := ⟨by decide +kernel⟩

private theorem excludes_034 : NoFullWindow 55181184 55443328 :=
  noFullWindow_of_covered (start := 55181184) (size := 262144)
    (by decide) (by decide) checked_034.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_035 : BlockCertificate 55443328 262144 := ⟨by decide +kernel⟩

private theorem excludes_035 : NoFullWindow 55443328 55705472 :=
  noFullWindow_of_covered (start := 55443328) (size := 262144)
    (by decide) (by decide) checked_035.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_036 : BlockCertificate 55705472 262144 := ⟨by decide +kernel⟩

private theorem excludes_036 : NoFullWindow 55705472 55967616 :=
  noFullWindow_of_covered (start := 55705472) (size := 262144)
    (by decide) (by decide) checked_036.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_037 : BlockCertificate 55967616 262144 := ⟨by decide +kernel⟩

private theorem excludes_037 : NoFullWindow 55967616 56229760 :=
  noFullWindow_of_covered (start := 55967616) (size := 262144)
    (by decide) (by decide) checked_037.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_038 : BlockCertificate 56229760 262144 := ⟨by decide +kernel⟩

private theorem excludes_038 : NoFullWindow 56229760 56491904 :=
  noFullWindow_of_covered (start := 56229760) (size := 262144)
    (by decide) (by decide) checked_038.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_039 : BlockCertificate 56491904 262144 := ⟨by decide +kernel⟩

private theorem excludes_039 : NoFullWindow 56491904 56754048 :=
  noFullWindow_of_covered (start := 56491904) (size := 262144)
    (by decide) (by decide) checked_039.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_040 : BlockCertificate 56754048 262144 := ⟨by decide +kernel⟩

private theorem excludes_040 : NoFullWindow 56754048 57016192 :=
  noFullWindow_of_covered (start := 56754048) (size := 262144)
    (by decide) (by decide) checked_040.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_041 : BlockCertificate 57016192 262144 := ⟨by decide +kernel⟩

private theorem excludes_041 : NoFullWindow 57016192 57278336 :=
  noFullWindow_of_covered (start := 57016192) (size := 262144)
    (by decide) (by decide) checked_041.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_042 : BlockCertificate 57278336 262144 := ⟨by decide +kernel⟩

private theorem excludes_042 : NoFullWindow 57278336 57540480 :=
  noFullWindow_of_covered (start := 57278336) (size := 262144)
    (by decide) (by decide) checked_042.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_043 : BlockCertificate 57540480 262144 := ⟨by decide +kernel⟩

private theorem excludes_043 : NoFullWindow 57540480 57802624 :=
  noFullWindow_of_covered (start := 57540480) (size := 262144)
    (by decide) (by decide) checked_043.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_044 : BlockCertificate 57802624 262144 := ⟨by decide +kernel⟩

private theorem excludes_044 : NoFullWindow 57802624 58064768 :=
  noFullWindow_of_covered (start := 57802624) (size := 262144)
    (by decide) (by decide) checked_044.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_045 : BlockCertificate 58064768 262144 := ⟨by decide +kernel⟩

private theorem excludes_045 : NoFullWindow 58064768 58326912 :=
  noFullWindow_of_covered (start := 58064768) (size := 262144)
    (by decide) (by decide) checked_045.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_046 : BlockCertificate 58326912 262144 := ⟨by decide +kernel⟩

private theorem excludes_046 : NoFullWindow 58326912 58589056 :=
  noFullWindow_of_covered (start := 58326912) (size := 262144)
    (by decide) (by decide) checked_046.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_047 : BlockCertificate 58589056 262144 := ⟨by decide +kernel⟩

private theorem excludes_047 : NoFullWindow 58589056 58851200 :=
  noFullWindow_of_covered (start := 58589056) (size := 262144)
    (by decide) (by decide) checked_047.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_048 : BlockCertificate 58851200 262144 := ⟨by decide +kernel⟩

private theorem excludes_048 : NoFullWindow 58851200 59113344 :=
  noFullWindow_of_covered (start := 58851200) (size := 262144)
    (by decide) (by decide) checked_048.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_049 : BlockCertificate 59113344 262144 := ⟨by decide +kernel⟩

private theorem excludes_049 : NoFullWindow 59113344 59375488 :=
  noFullWindow_of_covered (start := 59113344) (size := 262144)
    (by decide) (by decide) checked_049.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_050 : BlockCertificate 59375488 262144 := ⟨by decide +kernel⟩

private theorem excludes_050 : NoFullWindow 59375488 59637632 :=
  noFullWindow_of_covered (start := 59375488) (size := 262144)
    (by decide) (by decide) checked_050.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_051 : BlockCertificate 59637632 262144 := ⟨by decide +kernel⟩

private theorem excludes_051 : NoFullWindow 59637632 59899776 :=
  noFullWindow_of_covered (start := 59637632) (size := 262144)
    (by decide) (by decide) checked_051.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_052 : BlockCertificate 59899776 262144 := ⟨by decide +kernel⟩

private theorem excludes_052 : NoFullWindow 59899776 60161920 :=
  noFullWindow_of_covered (start := 59899776) (size := 262144)
    (by decide) (by decide) checked_052.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_053 : BlockCertificate 60161920 262144 := ⟨by decide +kernel⟩

private theorem excludes_053 : NoFullWindow 60161920 60424064 :=
  noFullWindow_of_covered (start := 60161920) (size := 262144)
    (by decide) (by decide) checked_053.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_054 : BlockCertificate 60424064 262144 := ⟨by decide +kernel⟩

private theorem excludes_054 : NoFullWindow 60424064 60686208 :=
  noFullWindow_of_covered (start := 60424064) (size := 262144)
    (by decide) (by decide) checked_054.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_055 : BlockCertificate 60686208 262144 := ⟨by decide +kernel⟩

private theorem excludes_055 : NoFullWindow 60686208 60948352 :=
  noFullWindow_of_covered (start := 60686208) (size := 262144)
    (by decide) (by decide) checked_055.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_056 : BlockCertificate 60948352 262144 := ⟨by decide +kernel⟩

private theorem excludes_056 : NoFullWindow 60948352 61210496 :=
  noFullWindow_of_covered (start := 60948352) (size := 262144)
    (by decide) (by decide) checked_056.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_057 : BlockCertificate 61210496 262144 := ⟨by decide +kernel⟩

private theorem excludes_057 : NoFullWindow 61210496 61472640 :=
  noFullWindow_of_covered (start := 61210496) (size := 262144)
    (by decide) (by decide) checked_057.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_058 : BlockCertificate 61472640 262144 := ⟨by decide +kernel⟩

private theorem excludes_058 : NoFullWindow 61472640 61734784 :=
  noFullWindow_of_covered (start := 61472640) (size := 262144)
    (by decide) (by decide) checked_058.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_059 : BlockCertificate 61734784 262144 := ⟨by decide +kernel⟩

private theorem excludes_059 : NoFullWindow 61734784 61996928 :=
  noFullWindow_of_covered (start := 61734784) (size := 262144)
    (by decide) (by decide) checked_059.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_060 : BlockCertificate 61996928 262144 := ⟨by decide +kernel⟩

private theorem excludes_060 : NoFullWindow 61996928 62259072 :=
  noFullWindow_of_covered (start := 61996928) (size := 262144)
    (by decide) (by decide) checked_060.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_061 : BlockCertificate 62259072 262144 := ⟨by decide +kernel⟩

private theorem excludes_061 : NoFullWindow 62259072 62521216 :=
  noFullWindow_of_covered (start := 62259072) (size := 262144)
    (by decide) (by decide) checked_061.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_062 : BlockCertificate 62521216 262144 := ⟨by decide +kernel⟩

private theorem excludes_062 : NoFullWindow 62521216 62783360 :=
  noFullWindow_of_covered (start := 62521216) (size := 262144)
    (by decide) (by decide) checked_062.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_063 : BlockCertificate 62783360 262144 := ⟨by decide +kernel⟩

private theorem excludes_063 : NoFullWindow 62783360 63045504 :=
  noFullWindow_of_covered (start := 62783360) (size := 262144)
    (by decide) (by decide) checked_063.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_064 : BlockCertificate 63045504 262144 := ⟨by decide +kernel⟩

private theorem excludes_064 : NoFullWindow 63045504 63307648 :=
  noFullWindow_of_covered (start := 63045504) (size := 262144)
    (by decide) (by decide) checked_064.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_065 : BlockCertificate 63307648 262144 := ⟨by decide +kernel⟩

private theorem excludes_065 : NoFullWindow 63307648 63569792 :=
  noFullWindow_of_covered (start := 63307648) (size := 262144)
    (by decide) (by decide) checked_065.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_066 : BlockCertificate 63569792 262144 := ⟨by decide +kernel⟩

private theorem excludes_066 : NoFullWindow 63569792 63831936 :=
  noFullWindow_of_covered (start := 63569792) (size := 262144)
    (by decide) (by decide) checked_066.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_067 : BlockCertificate 63831936 262144 := ⟨by decide +kernel⟩

private theorem excludes_067 : NoFullWindow 63831936 64094080 :=
  noFullWindow_of_covered (start := 63831936) (size := 262144)
    (by decide) (by decide) checked_067.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_068 : BlockCertificate 64094080 262144 := ⟨by decide +kernel⟩

private theorem excludes_068 : NoFullWindow 64094080 64356224 :=
  noFullWindow_of_covered (start := 64094080) (size := 262144)
    (by decide) (by decide) checked_068.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_069 : BlockCertificate 64356224 262144 := ⟨by decide +kernel⟩

private theorem excludes_069 : NoFullWindow 64356224 64618368 :=
  noFullWindow_of_covered (start := 64356224) (size := 262144)
    (by decide) (by decide) checked_069.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_070 : BlockCertificate 64618368 262144 := ⟨by decide +kernel⟩

private theorem excludes_070 : NoFullWindow 64618368 64880512 :=
  noFullWindow_of_covered (start := 64618368) (size := 262144)
    (by decide) (by decide) checked_070.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_071 : BlockCertificate 64880512 262144 := ⟨by decide +kernel⟩

private theorem excludes_071 : NoFullWindow 64880512 65142656 :=
  noFullWindow_of_covered (start := 64880512) (size := 262144)
    (by decide) (by decide) checked_071.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_072 : BlockCertificate 65142656 262144 := ⟨by decide +kernel⟩

private theorem excludes_072 : NoFullWindow 65142656 65404800 :=
  noFullWindow_of_covered (start := 65142656) (size := 262144)
    (by decide) (by decide) checked_072.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_073 : BlockCertificate 65404800 262144 := ⟨by decide +kernel⟩

private theorem excludes_073 : NoFullWindow 65404800 65666944 :=
  noFullWindow_of_covered (start := 65404800) (size := 262144)
    (by decide) (by decide) checked_073.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_074 : BlockCertificate 65666944 262144 := ⟨by decide +kernel⟩

private theorem excludes_074 : NoFullWindow 65666944 65929088 :=
  noFullWindow_of_covered (start := 65666944) (size := 262144)
    (by decide) (by decide) checked_074.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_075 : BlockCertificate 65929088 262144 := ⟨by decide +kernel⟩

private theorem excludes_075 : NoFullWindow 65929088 66191232 :=
  noFullWindow_of_covered (start := 65929088) (size := 262144)
    (by decide) (by decide) checked_075.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_076 : BlockCertificate 66191232 262144 := ⟨by decide +kernel⟩

private theorem excludes_076 : NoFullWindow 66191232 66453376 :=
  noFullWindow_of_covered (start := 66191232) (size := 262144)
    (by decide) (by decide) checked_076.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_077 : BlockCertificate 66453376 262144 := ⟨by decide +kernel⟩

private theorem excludes_077 : NoFullWindow 66453376 66715520 :=
  noFullWindow_of_covered (start := 66453376) (size := 262144)
    (by decide) (by decide) checked_077.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_078 : BlockCertificate 66715520 262144 := ⟨by decide +kernel⟩

private theorem excludes_078 : NoFullWindow 66715520 66977664 :=
  noFullWindow_of_covered (start := 66715520) (size := 262144)
    (by decide) (by decide) checked_078.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_079 : BlockCertificate 66977664 262144 := ⟨by decide +kernel⟩

private theorem excludes_079 : NoFullWindow 66977664 67239808 :=
  noFullWindow_of_covered (start := 66977664) (size := 262144)
    (by decide) (by decide) checked_079.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_080 : BlockCertificate 67239808 262144 := ⟨by decide +kernel⟩

private theorem excludes_080 : NoFullWindow 67239808 67501952 :=
  noFullWindow_of_covered (start := 67239808) (size := 262144)
    (by decide) (by decide) checked_080.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_081 : BlockCertificate 67501952 262144 := ⟨by decide +kernel⟩

private theorem excludes_081 : NoFullWindow 67501952 67764096 :=
  noFullWindow_of_covered (start := 67501952) (size := 262144)
    (by decide) (by decide) checked_081.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_082 : BlockCertificate 67764096 262144 := ⟨by decide +kernel⟩

private theorem excludes_082 : NoFullWindow 67764096 68026240 :=
  noFullWindow_of_covered (start := 67764096) (size := 262144)
    (by decide) (by decide) checked_082.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_083 : BlockCertificate 68026240 262144 := ⟨by decide +kernel⟩

private theorem excludes_083 : NoFullWindow 68026240 68288384 :=
  noFullWindow_of_covered (start := 68026240) (size := 262144)
    (by decide) (by decide) checked_083.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_084 : BlockCertificate 68288384 262144 := ⟨by decide +kernel⟩

private theorem excludes_084 : NoFullWindow 68288384 68550528 :=
  noFullWindow_of_covered (start := 68288384) (size := 262144)
    (by decide) (by decide) checked_084.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_085 : BlockCertificate 68550528 262144 := ⟨by decide +kernel⟩

private theorem excludes_085 : NoFullWindow 68550528 68812672 :=
  noFullWindow_of_covered (start := 68550528) (size := 262144)
    (by decide) (by decide) checked_085.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_086 : BlockCertificate 68812672 262144 := ⟨by decide +kernel⟩

private theorem excludes_086 : NoFullWindow 68812672 69074816 :=
  noFullWindow_of_covered (start := 68812672) (size := 262144)
    (by decide) (by decide) checked_086.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_087 : BlockCertificate 69074816 262144 := ⟨by decide +kernel⟩

private theorem excludes_087 : NoFullWindow 69074816 69336960 :=
  noFullWindow_of_covered (start := 69074816) (size := 262144)
    (by decide) (by decide) checked_087.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_088 : BlockCertificate 69336960 262144 := ⟨by decide +kernel⟩

private theorem excludes_088 : NoFullWindow 69336960 69599104 :=
  noFullWindow_of_covered (start := 69336960) (size := 262144)
    (by decide) (by decide) checked_088.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_089 : BlockCertificate 69599104 262144 := ⟨by decide +kernel⟩

private theorem excludes_089 : NoFullWindow 69599104 69861248 :=
  noFullWindow_of_covered (start := 69599104) (size := 262144)
    (by decide) (by decide) checked_089.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_090 : BlockCertificate 69861248 262144 := ⟨by decide +kernel⟩

private theorem excludes_090 : NoFullWindow 69861248 70123392 :=
  noFullWindow_of_covered (start := 69861248) (size := 262144)
    (by decide) (by decide) checked_090.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_091 : BlockCertificate 70123392 262144 := ⟨by decide +kernel⟩

private theorem excludes_091 : NoFullWindow 70123392 70385536 :=
  noFullWindow_of_covered (start := 70123392) (size := 262144)
    (by decide) (by decide) checked_091.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_092 : BlockCertificate 70385536 262144 := ⟨by decide +kernel⟩

private theorem excludes_092 : NoFullWindow 70385536 70647680 :=
  noFullWindow_of_covered (start := 70385536) (size := 262144)
    (by decide) (by decide) checked_092.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_093 : BlockCertificate 70647680 262144 := ⟨by decide +kernel⟩

private theorem excludes_093 : NoFullWindow 70647680 70909824 :=
  noFullWindow_of_covered (start := 70647680) (size := 262144)
    (by decide) (by decide) checked_093.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_094 : BlockCertificate 70909824 262144 := ⟨by decide +kernel⟩

private theorem excludes_094 : NoFullWindow 70909824 71171968 :=
  noFullWindow_of_covered (start := 70909824) (size := 262144)
    (by decide) (by decide) checked_094.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_095 : BlockCertificate 71171968 262144 := ⟨by decide +kernel⟩

private theorem excludes_095 : NoFullWindow 71171968 71434112 :=
  noFullWindow_of_covered (start := 71171968) (size := 262144)
    (by decide) (by decide) checked_095.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_096 : BlockCertificate 71434112 262144 := ⟨by decide +kernel⟩

private theorem excludes_096 : NoFullWindow 71434112 71696256 :=
  noFullWindow_of_covered (start := 71434112) (size := 262144)
    (by decide) (by decide) checked_096.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_097 : BlockCertificate 71696256 262144 := ⟨by decide +kernel⟩

private theorem excludes_097 : NoFullWindow 71696256 71958400 :=
  noFullWindow_of_covered (start := 71696256) (size := 262144)
    (by decide) (by decide) checked_097.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_098 : BlockCertificate 71958400 262144 := ⟨by decide +kernel⟩

private theorem excludes_098 : NoFullWindow 71958400 72220544 :=
  noFullWindow_of_covered (start := 71958400) (size := 262144)
    (by decide) (by decide) checked_098.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_099 : BlockCertificate 72220544 262144 := ⟨by decide +kernel⟩

private theorem excludes_099 : NoFullWindow 72220544 72482688 :=
  noFullWindow_of_covered (start := 72220544) (size := 262144)
    (by decide) (by decide) checked_099.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_100 : BlockCertificate 72482688 262144 := ⟨by decide +kernel⟩

private theorem excludes_100 : NoFullWindow 72482688 72744832 :=
  noFullWindow_of_covered (start := 72482688) (size := 262144)
    (by decide) (by decide) checked_100.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_101 : BlockCertificate 72744832 262144 := ⟨by decide +kernel⟩

private theorem excludes_101 : NoFullWindow 72744832 73006976 :=
  noFullWindow_of_covered (start := 72744832) (size := 262144)
    (by decide) (by decide) checked_101.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_102 : BlockCertificate 73006976 262144 := ⟨by decide +kernel⟩

private theorem excludes_102 : NoFullWindow 73006976 73269120 :=
  noFullWindow_of_covered (start := 73006976) (size := 262144)
    (by decide) (by decide) checked_102.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_103 : BlockCertificate 73269120 262144 := ⟨by decide +kernel⟩

private theorem excludes_103 : NoFullWindow 73269120 73531264 :=
  noFullWindow_of_covered (start := 73269120) (size := 262144)
    (by decide) (by decide) checked_103.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_104 : BlockCertificate 73531264 262144 := ⟨by decide +kernel⟩

private theorem excludes_104 : NoFullWindow 73531264 73793408 :=
  noFullWindow_of_covered (start := 73531264) (size := 262144)
    (by decide) (by decide) checked_104.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_105 : BlockCertificate 73793408 262144 := ⟨by decide +kernel⟩

private theorem excludes_105 : NoFullWindow 73793408 74055552 :=
  noFullWindow_of_covered (start := 73793408) (size := 262144)
    (by decide) (by decide) checked_105.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_106 : BlockCertificate 74055552 262144 := ⟨by decide +kernel⟩

private theorem excludes_106 : NoFullWindow 74055552 74317696 :=
  noFullWindow_of_covered (start := 74055552) (size := 262144)
    (by decide) (by decide) checked_106.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_107 : BlockCertificate 74317696 262144 := ⟨by decide +kernel⟩

private theorem excludes_107 : NoFullWindow 74317696 74579840 :=
  noFullWindow_of_covered (start := 74317696) (size := 262144)
    (by decide) (by decide) checked_107.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_108 : BlockCertificate 74579840 262144 := ⟨by decide +kernel⟩

private theorem excludes_108 : NoFullWindow 74579840 74841984 :=
  noFullWindow_of_covered (start := 74579840) (size := 262144)
    (by decide) (by decide) checked_108.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_109 : BlockCertificate 74841984 262144 := ⟨by decide +kernel⟩

private theorem excludes_109 : NoFullWindow 74841984 75104128 :=
  noFullWindow_of_covered (start := 74841984) (size := 262144)
    (by decide) (by decide) checked_109.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_110 : BlockCertificate 75104128 262144 := ⟨by decide +kernel⟩

private theorem excludes_110 : NoFullWindow 75104128 75366272 :=
  noFullWindow_of_covered (start := 75104128) (size := 262144)
    (by decide) (by decide) checked_110.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_111 : BlockCertificate 75366272 262144 := ⟨by decide +kernel⟩

private theorem excludes_111 : NoFullWindow 75366272 75628416 :=
  noFullWindow_of_covered (start := 75366272) (size := 262144)
    (by decide) (by decide) checked_111.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_112 : BlockCertificate 75628416 262144 := ⟨by decide +kernel⟩

private theorem excludes_112 : NoFullWindow 75628416 75890560 :=
  noFullWindow_of_covered (start := 75628416) (size := 262144)
    (by decide) (by decide) checked_112.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_113 : BlockCertificate 75890560 262144 := ⟨by decide +kernel⟩

private theorem excludes_113 : NoFullWindow 75890560 76152704 :=
  noFullWindow_of_covered (start := 75890560) (size := 262144)
    (by decide) (by decide) checked_113.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_114 : BlockCertificate 76152704 262144 := ⟨by decide +kernel⟩

private theorem excludes_114 : NoFullWindow 76152704 76414848 :=
  noFullWindow_of_covered (start := 76152704) (size := 262144)
    (by decide) (by decide) checked_114.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_115 : BlockCertificate 76414848 262144 := ⟨by decide +kernel⟩

private theorem excludes_115 : NoFullWindow 76414848 76676992 :=
  noFullWindow_of_covered (start := 76414848) (size := 262144)
    (by decide) (by decide) checked_115.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_116 : BlockCertificate 76676992 262144 := ⟨by decide +kernel⟩

private theorem excludes_116 : NoFullWindow 76676992 76939136 :=
  noFullWindow_of_covered (start := 76676992) (size := 262144)
    (by decide) (by decide) checked_116.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_117 : BlockCertificate 76939136 262144 := ⟨by decide +kernel⟩

private theorem excludes_117 : NoFullWindow 76939136 77201280 :=
  noFullWindow_of_covered (start := 76939136) (size := 262144)
    (by decide) (by decide) checked_117.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_118 : BlockCertificate 77201280 262144 := ⟨by decide +kernel⟩

private theorem excludes_118 : NoFullWindow 77201280 77463424 :=
  noFullWindow_of_covered (start := 77201280) (size := 262144)
    (by decide) (by decide) checked_118.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_119 : BlockCertificate 77463424 262144 := ⟨by decide +kernel⟩

private theorem excludes_119 : NoFullWindow 77463424 77725568 :=
  noFullWindow_of_covered (start := 77463424) (size := 262144)
    (by decide) (by decide) checked_119.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_120 : BlockCertificate 77725568 262144 := ⟨by decide +kernel⟩

private theorem excludes_120 : NoFullWindow 77725568 77987712 :=
  noFullWindow_of_covered (start := 77725568) (size := 262144)
    (by decide) (by decide) checked_120.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_121 : BlockCertificate 77987712 262144 := ⟨by decide +kernel⟩

private theorem excludes_121 : NoFullWindow 77987712 78249856 :=
  noFullWindow_of_covered (start := 77987712) (size := 262144)
    (by decide) (by decide) checked_121.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_122 : BlockCertificate 78249856 262144 := ⟨by decide +kernel⟩

private theorem excludes_122 : NoFullWindow 78249856 78512000 :=
  noFullWindow_of_covered (start := 78249856) (size := 262144)
    (by decide) (by decide) checked_122.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_123 : BlockCertificate 78512000 262144 := ⟨by decide +kernel⟩

private theorem excludes_123 : NoFullWindow 78512000 78774144 :=
  noFullWindow_of_covered (start := 78512000) (size := 262144)
    (by decide) (by decide) checked_123.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_124 : BlockCertificate 78774144 262144 := ⟨by decide +kernel⟩

private theorem excludes_124 : NoFullWindow 78774144 79036288 :=
  noFullWindow_of_covered (start := 78774144) (size := 262144)
    (by decide) (by decide) checked_124.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_125 : BlockCertificate 79036288 262144 := ⟨by decide +kernel⟩

private theorem excludes_125 : NoFullWindow 79036288 79298432 :=
  noFullWindow_of_covered (start := 79036288) (size := 262144)
    (by decide) (by decide) checked_125.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_126 : BlockCertificate 79298432 262144 := ⟨by decide +kernel⟩

private theorem excludes_126 : NoFullWindow 79298432 79560576 :=
  noFullWindow_of_covered (start := 79298432) (size := 262144)
    (by decide) (by decide) checked_126.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_127 : BlockCertificate 79560576 262144 := ⟨by decide +kernel⟩

private theorem excludes_127 : NoFullWindow 79560576 79822720 :=
  noFullWindow_of_covered (start := 79560576) (size := 262144)
    (by decide) (by decide) checked_127.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_128 : BlockCertificate 79822720 262144 := ⟨by decide +kernel⟩

private theorem excludes_128 : NoFullWindow 79822720 80084864 :=
  noFullWindow_of_covered (start := 79822720) (size := 262144)
    (by decide) (by decide) checked_128.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_129 : BlockCertificate 80084864 262144 := ⟨by decide +kernel⟩

private theorem excludes_129 : NoFullWindow 80084864 80347008 :=
  noFullWindow_of_covered (start := 80084864) (size := 262144)
    (by decide) (by decide) checked_129.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_130 : BlockCertificate 80347008 262144 := ⟨by decide +kernel⟩

private theorem excludes_130 : NoFullWindow 80347008 80609152 :=
  noFullWindow_of_covered (start := 80347008) (size := 262144)
    (by decide) (by decide) checked_130.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_131 : BlockCertificate 80609152 262144 := ⟨by decide +kernel⟩

private theorem excludes_131 : NoFullWindow 80609152 80871296 :=
  noFullWindow_of_covered (start := 80609152) (size := 262144)
    (by decide) (by decide) checked_131.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_132 : BlockCertificate 80871296 262144 := ⟨by decide +kernel⟩

private theorem excludes_132 : NoFullWindow 80871296 81133440 :=
  noFullWindow_of_covered (start := 80871296) (size := 262144)
    (by decide) (by decide) checked_132.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_133 : BlockCertificate 81133440 262144 := ⟨by decide +kernel⟩

private theorem excludes_133 : NoFullWindow 81133440 81395584 :=
  noFullWindow_of_covered (start := 81133440) (size := 262144)
    (by decide) (by decide) checked_133.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_134 : BlockCertificate 81395584 262144 := ⟨by decide +kernel⟩

private theorem excludes_134 : NoFullWindow 81395584 81657728 :=
  noFullWindow_of_covered (start := 81395584) (size := 262144)
    (by decide) (by decide) checked_134.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_135 : BlockCertificate 81657728 262144 := ⟨by decide +kernel⟩

private theorem excludes_135 : NoFullWindow 81657728 81919872 :=
  noFullWindow_of_covered (start := 81657728) (size := 262144)
    (by decide) (by decide) checked_135.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_136 : BlockCertificate 81919872 262144 := ⟨by decide +kernel⟩

private theorem excludes_136 : NoFullWindow 81919872 82182016 :=
  noFullWindow_of_covered (start := 81919872) (size := 262144)
    (by decide) (by decide) checked_136.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_137 : BlockCertificate 82182016 262144 := ⟨by decide +kernel⟩

private theorem excludes_137 : NoFullWindow 82182016 82444160 :=
  noFullWindow_of_covered (start := 82182016) (size := 262144)
    (by decide) (by decide) checked_137.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_138 : BlockCertificate 82444160 262144 := ⟨by decide +kernel⟩

private theorem excludes_138 : NoFullWindow 82444160 82706304 :=
  noFullWindow_of_covered (start := 82444160) (size := 262144)
    (by decide) (by decide) checked_138.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_139 : BlockCertificate 82706304 262144 := ⟨by decide +kernel⟩

private theorem excludes_139 : NoFullWindow 82706304 82968448 :=
  noFullWindow_of_covered (start := 82706304) (size := 262144)
    (by decide) (by decide) checked_139.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_140 : BlockCertificate 82968448 262144 := ⟨by decide +kernel⟩

private theorem excludes_140 : NoFullWindow 82968448 83230592 :=
  noFullWindow_of_covered (start := 82968448) (size := 262144)
    (by decide) (by decide) checked_140.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_141 : BlockCertificate 83230592 262144 := ⟨by decide +kernel⟩

private theorem excludes_141 : NoFullWindow 83230592 83492736 :=
  noFullWindow_of_covered (start := 83230592) (size := 262144)
    (by decide) (by decide) checked_141.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_142 : BlockCertificate 83492736 262144 := ⟨by decide +kernel⟩

private theorem excludes_142 : NoFullWindow 83492736 83754880 :=
  noFullWindow_of_covered (start := 83492736) (size := 262144)
    (by decide) (by decide) checked_142.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_143 : BlockCertificate 83754880 262144 := ⟨by decide +kernel⟩

private theorem excludes_143 : NoFullWindow 83754880 84017024 :=
  noFullWindow_of_covered (start := 83754880) (size := 262144)
    (by decide) (by decide) checked_143.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_144 : BlockCertificate 84017024 262144 := ⟨by decide +kernel⟩

private theorem excludes_144 : NoFullWindow 84017024 84279168 :=
  noFullWindow_of_covered (start := 84017024) (size := 262144)
    (by decide) (by decide) checked_144.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_145 : BlockCertificate 84279168 262144 := ⟨by decide +kernel⟩

private theorem excludes_145 : NoFullWindow 84279168 84541312 :=
  noFullWindow_of_covered (start := 84279168) (size := 262144)
    (by decide) (by decide) checked_145.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_146 : BlockCertificate 84541312 262144 := ⟨by decide +kernel⟩

private theorem excludes_146 : NoFullWindow 84541312 84803456 :=
  noFullWindow_of_covered (start := 84541312) (size := 262144)
    (by decide) (by decide) checked_146.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_147 : BlockCertificate 84803456 262144 := ⟨by decide +kernel⟩

private theorem excludes_147 : NoFullWindow 84803456 85065600 :=
  noFullWindow_of_covered (start := 84803456) (size := 262144)
    (by decide) (by decide) checked_147.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_148 : BlockCertificate 85065600 262144 := ⟨by decide +kernel⟩

private theorem excludes_148 : NoFullWindow 85065600 85327744 :=
  noFullWindow_of_covered (start := 85065600) (size := 262144)
    (by decide) (by decide) checked_148.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_149 : BlockCertificate 85327744 262144 := ⟨by decide +kernel⟩

private theorem excludes_149 : NoFullWindow 85327744 85589888 :=
  noFullWindow_of_covered (start := 85327744) (size := 262144)
    (by decide) (by decide) checked_149.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_150 : BlockCertificate 85589888 262144 := ⟨by decide +kernel⟩

private theorem excludes_150 : NoFullWindow 85589888 85852032 :=
  noFullWindow_of_covered (start := 85589888) (size := 262144)
    (by decide) (by decide) checked_150.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_151 : BlockCertificate 85852032 262144 := ⟨by decide +kernel⟩

private theorem excludes_151 : NoFullWindow 85852032 86114176 :=
  noFullWindow_of_covered (start := 85852032) (size := 262144)
    (by decide) (by decide) checked_151.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_152 : BlockCertificate 86114176 262144 := ⟨by decide +kernel⟩

private theorem excludes_152 : NoFullWindow 86114176 86376320 :=
  noFullWindow_of_covered (start := 86114176) (size := 262144)
    (by decide) (by decide) checked_152.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_153 : BlockCertificate 86376320 262144 := ⟨by decide +kernel⟩

private theorem excludes_153 : NoFullWindow 86376320 86638464 :=
  noFullWindow_of_covered (start := 86376320) (size := 262144)
    (by decide) (by decide) checked_153.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_154 : BlockCertificate 86638464 262144 := ⟨by decide +kernel⟩

private theorem excludes_154 : NoFullWindow 86638464 86900608 :=
  noFullWindow_of_covered (start := 86638464) (size := 262144)
    (by decide) (by decide) checked_154.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_155 : BlockCertificate 86900608 262144 := ⟨by decide +kernel⟩

private theorem excludes_155 : NoFullWindow 86900608 87162752 :=
  noFullWindow_of_covered (start := 86900608) (size := 262144)
    (by decide) (by decide) checked_155.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_156 : BlockCertificate 87162752 262144 := ⟨by decide +kernel⟩

private theorem excludes_156 : NoFullWindow 87162752 87424896 :=
  noFullWindow_of_covered (start := 87162752) (size := 262144)
    (by decide) (by decide) checked_156.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_157 : BlockCertificate 87424896 262144 := ⟨by decide +kernel⟩

private theorem excludes_157 : NoFullWindow 87424896 87687040 :=
  noFullWindow_of_covered (start := 87424896) (size := 262144)
    (by decide) (by decide) checked_157.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_158 : BlockCertificate 87687040 262144 := ⟨by decide +kernel⟩

private theorem excludes_158 : NoFullWindow 87687040 87949184 :=
  noFullWindow_of_covered (start := 87687040) (size := 262144)
    (by decide) (by decide) checked_158.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_159 : BlockCertificate 87949184 262144 := ⟨by decide +kernel⟩

private theorem excludes_159 : NoFullWindow 87949184 88211328 :=
  noFullWindow_of_covered (start := 87949184) (size := 262144)
    (by decide) (by decide) checked_159.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_160 : BlockCertificate 88211328 262144 := ⟨by decide +kernel⟩

private theorem excludes_160 : NoFullWindow 88211328 88473472 :=
  noFullWindow_of_covered (start := 88211328) (size := 262144)
    (by decide) (by decide) checked_160.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_161 : BlockCertificate 88473472 262144 := ⟨by decide +kernel⟩

private theorem excludes_161 : NoFullWindow 88473472 88735616 :=
  noFullWindow_of_covered (start := 88473472) (size := 262144)
    (by decide) (by decide) checked_161.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_162 : BlockCertificate 88735616 262144 := ⟨by decide +kernel⟩

private theorem excludes_162 : NoFullWindow 88735616 88997760 :=
  noFullWindow_of_covered (start := 88735616) (size := 262144)
    (by decide) (by decide) checked_162.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_163 : BlockCertificate 88997760 262144 := ⟨by decide +kernel⟩

private theorem excludes_163 : NoFullWindow 88997760 89259904 :=
  noFullWindow_of_covered (start := 88997760) (size := 262144)
    (by decide) (by decide) checked_163.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_164 : BlockCertificate 89259904 262144 := ⟨by decide +kernel⟩

private theorem excludes_164 : NoFullWindow 89259904 89522048 :=
  noFullWindow_of_covered (start := 89259904) (size := 262144)
    (by decide) (by decide) checked_164.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_165 : BlockCertificate 89522048 262144 := ⟨by decide +kernel⟩

private theorem excludes_165 : NoFullWindow 89522048 89784192 :=
  noFullWindow_of_covered (start := 89522048) (size := 262144)
    (by decide) (by decide) checked_165.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_166 : BlockCertificate 89784192 262144 := ⟨by decide +kernel⟩

private theorem excludes_166 : NoFullWindow 89784192 90046336 :=
  noFullWindow_of_covered (start := 89784192) (size := 262144)
    (by decide) (by decide) checked_166.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_167 : BlockCertificate 90046336 262144 := ⟨by decide +kernel⟩

private theorem excludes_167 : NoFullWindow 90046336 90308480 :=
  noFullWindow_of_covered (start := 90046336) (size := 262144)
    (by decide) (by decide) checked_167.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_168 : BlockCertificate 90308480 262144 := ⟨by decide +kernel⟩

private theorem excludes_168 : NoFullWindow 90308480 90570624 :=
  noFullWindow_of_covered (start := 90308480) (size := 262144)
    (by decide) (by decide) checked_168.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_169 : BlockCertificate 90570624 262144 := ⟨by decide +kernel⟩

private theorem excludes_169 : NoFullWindow 90570624 90832768 :=
  noFullWindow_of_covered (start := 90570624) (size := 262144)
    (by decide) (by decide) checked_169.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_170 : BlockCertificate 90832768 262144 := ⟨by decide +kernel⟩

private theorem excludes_170 : NoFullWindow 90832768 91094912 :=
  noFullWindow_of_covered (start := 90832768) (size := 262144)
    (by decide) (by decide) checked_170.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_171 : BlockCertificate 91094912 262144 := ⟨by decide +kernel⟩

private theorem excludes_171 : NoFullWindow 91094912 91357056 :=
  noFullWindow_of_covered (start := 91094912) (size := 262144)
    (by decide) (by decide) checked_171.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_172 : BlockCertificate 91357056 262144 := ⟨by decide +kernel⟩

private theorem excludes_172 : NoFullWindow 91357056 91619200 :=
  noFullWindow_of_covered (start := 91357056) (size := 262144)
    (by decide) (by decide) checked_172.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_173 : BlockCertificate 91619200 262144 := ⟨by decide +kernel⟩

private theorem excludes_173 : NoFullWindow 91619200 91881344 :=
  noFullWindow_of_covered (start := 91619200) (size := 262144)
    (by decide) (by decide) checked_173.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_174 : BlockCertificate 91881344 262144 := ⟨by decide +kernel⟩

private theorem excludes_174 : NoFullWindow 91881344 92143488 :=
  noFullWindow_of_covered (start := 91881344) (size := 262144)
    (by decide) (by decide) checked_174.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_175 : BlockCertificate 92143488 262144 := ⟨by decide +kernel⟩

private theorem excludes_175 : NoFullWindow 92143488 92405632 :=
  noFullWindow_of_covered (start := 92143488) (size := 262144)
    (by decide) (by decide) checked_175.checked

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
def checked_176 : BlockCertificate 92405632 130918 := ⟨by decide +kernel⟩

private theorem excludes_176 : NoFullWindow 92405632 92536550 :=
  noFullWindow_of_covered (start := 92405632) (size := 130918)
    (by decide) (by decide) checked_176.checked

theorem full_coverage : NoFullWindow 46268288 92536550 :=
  (join_noFullWindow (join_noFullWindow (join_noFullWindow (join_noFullWindow (join_noFullWindow
  (join_noFullWindow (join_noFullWindow excludes_000 excludes_001) (join_noFullWindow excludes_002
  (join_noFullWindow excludes_003 excludes_004))) (join_noFullWindow (join_noFullWindow excludes_005
  (join_noFullWindow excludes_006 excludes_007)) (join_noFullWindow excludes_008 (join_noFullWindow
  excludes_009 excludes_010)))) (join_noFullWindow (join_noFullWindow (join_noFullWindow
  excludes_011 excludes_012) (join_noFullWindow excludes_013 (join_noFullWindow excludes_014
  excludes_015))) (join_noFullWindow (join_noFullWindow excludes_016 (join_noFullWindow excludes_017
  excludes_018)) (join_noFullWindow excludes_019 (join_noFullWindow excludes_020 excludes_021)))))
  (join_noFullWindow (join_noFullWindow (join_noFullWindow (join_noFullWindow excludes_022
  excludes_023) (join_noFullWindow excludes_024 (join_noFullWindow excludes_025 excludes_026)))
  (join_noFullWindow (join_noFullWindow excludes_027 (join_noFullWindow excludes_028 excludes_029))
  (join_noFullWindow excludes_030 (join_noFullWindow excludes_031 excludes_032))))
  (join_noFullWindow (join_noFullWindow (join_noFullWindow excludes_033 excludes_034)
  (join_noFullWindow excludes_035 (join_noFullWindow excludes_036 excludes_037))) (join_noFullWindow
  (join_noFullWindow excludes_038 (join_noFullWindow excludes_039 excludes_040)) (join_noFullWindow
  excludes_041 (join_noFullWindow excludes_042 excludes_043)))))) (join_noFullWindow
  (join_noFullWindow (join_noFullWindow (join_noFullWindow (join_noFullWindow excludes_044
  excludes_045) (join_noFullWindow excludes_046 (join_noFullWindow excludes_047 excludes_048)))
  (join_noFullWindow (join_noFullWindow excludes_049 (join_noFullWindow excludes_050 excludes_051))
  (join_noFullWindow excludes_052 (join_noFullWindow excludes_053 excludes_054))))
  (join_noFullWindow (join_noFullWindow (join_noFullWindow excludes_055 excludes_056)
  (join_noFullWindow excludes_057 (join_noFullWindow excludes_058 excludes_059))) (join_noFullWindow
  (join_noFullWindow excludes_060 (join_noFullWindow excludes_061 excludes_062)) (join_noFullWindow
  excludes_063 (join_noFullWindow excludes_064 excludes_065))))) (join_noFullWindow
  (join_noFullWindow (join_noFullWindow (join_noFullWindow excludes_066 excludes_067)
  (join_noFullWindow excludes_068 (join_noFullWindow excludes_069 excludes_070))) (join_noFullWindow
  (join_noFullWindow excludes_071 (join_noFullWindow excludes_072 excludes_073)) (join_noFullWindow
  excludes_074 (join_noFullWindow excludes_075 excludes_076)))) (join_noFullWindow
  (join_noFullWindow (join_noFullWindow excludes_077 excludes_078) (join_noFullWindow excludes_079
  (join_noFullWindow excludes_080 excludes_081))) (join_noFullWindow (join_noFullWindow excludes_082
  (join_noFullWindow excludes_083 excludes_084)) (join_noFullWindow excludes_085 (join_noFullWindow
  excludes_086 excludes_087))))))) (join_noFullWindow (join_noFullWindow (join_noFullWindow
  (join_noFullWindow (join_noFullWindow (join_noFullWindow excludes_088 excludes_089)
  (join_noFullWindow excludes_090 (join_noFullWindow excludes_091 excludes_092))) (join_noFullWindow
  (join_noFullWindow excludes_093 (join_noFullWindow excludes_094 excludes_095)) (join_noFullWindow
  excludes_096 (join_noFullWindow excludes_097 excludes_098)))) (join_noFullWindow
  (join_noFullWindow (join_noFullWindow excludes_099 excludes_100) (join_noFullWindow excludes_101
  (join_noFullWindow excludes_102 excludes_103))) (join_noFullWindow (join_noFullWindow excludes_104
  (join_noFullWindow excludes_105 excludes_106)) (join_noFullWindow excludes_107 (join_noFullWindow
  excludes_108 excludes_109))))) (join_noFullWindow (join_noFullWindow (join_noFullWindow
  (join_noFullWindow excludes_110 excludes_111) (join_noFullWindow excludes_112 (join_noFullWindow
  excludes_113 excludes_114))) (join_noFullWindow (join_noFullWindow excludes_115 (join_noFullWindow
  excludes_116 excludes_117)) (join_noFullWindow excludes_118 (join_noFullWindow excludes_119
  excludes_120)))) (join_noFullWindow (join_noFullWindow (join_noFullWindow excludes_121
  excludes_122) (join_noFullWindow excludes_123 (join_noFullWindow excludes_124 excludes_125)))
  (join_noFullWindow (join_noFullWindow excludes_126 (join_noFullWindow excludes_127 excludes_128))
  (join_noFullWindow excludes_129 (join_noFullWindow excludes_130 excludes_131))))))
  (join_noFullWindow (join_noFullWindow (join_noFullWindow (join_noFullWindow (join_noFullWindow
  excludes_132 excludes_133) (join_noFullWindow excludes_134 (join_noFullWindow excludes_135
  excludes_136))) (join_noFullWindow (join_noFullWindow excludes_137 (join_noFullWindow excludes_138
  excludes_139)) (join_noFullWindow excludes_140 (join_noFullWindow excludes_141 excludes_142))))
  (join_noFullWindow (join_noFullWindow (join_noFullWindow excludes_143 excludes_144)
  (join_noFullWindow excludes_145 (join_noFullWindow excludes_146 excludes_147))) (join_noFullWindow
  (join_noFullWindow excludes_148 (join_noFullWindow excludes_149 excludes_150)) (join_noFullWindow
  excludes_151 (join_noFullWindow excludes_152 excludes_153))))) (join_noFullWindow
  (join_noFullWindow (join_noFullWindow (join_noFullWindow excludes_154 excludes_155)
  (join_noFullWindow excludes_156 (join_noFullWindow excludes_157 excludes_158))) (join_noFullWindow
  (join_noFullWindow excludes_159 (join_noFullWindow excludes_160 excludes_161)) (join_noFullWindow
  excludes_162 (join_noFullWindow excludes_163 excludes_164)))) (join_noFullWindow
  (join_noFullWindow (join_noFullWindow excludes_165 (join_noFullWindow excludes_166 excludes_167))
  (join_noFullWindow excludes_168 (join_noFullWindow excludes_169 excludes_170))) (join_noFullWindow
  (join_noFullWindow excludes_171 (join_noFullWindow excludes_172 excludes_173)) (join_noFullWindow
  excludes_174 (join_noFullWindow excludes_175 excludes_176))))))))

end Erdos396OverlapCompact

#print axioms Erdos396OverlapCompact.full_coverage

theorem OMA.disproof :
    ¬ OMA.R_Erdos396_erdos_396_R1_H2_R1_H2_R2_H2_R1_H2_R2_H1_R2.H2 :=
  Erdos396OverlapCompact.exact_refutation_from_coverage Erdos396OverlapCompact.full_coverage

#print axioms OMA.disproof
