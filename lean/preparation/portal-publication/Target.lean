import Mathlib.Combinatorics.Enumerative.Partition.Basic
import Mathlib.Data.Nat.Prime.Basic

noncomputable def sureshCount (n : ℕ) : ℕ :=
  ((Nat.Partition.distincts n).filter fun p => Nat.Prime (n + p.parts.prod)).card

def sureshValues : List ℕ :=
  [1,0,1,1,1,1,3,1,3,2,4,2,6,2,5,3,15,1,26,1,10,6,44,3,27,6,24,7,113,4,138,9,29,14,73,5,273,12,57,13,483,8,588,19,53,31,920,9,651,17,170,38,1714,16,581,37,279,63,3146,10,3765,88,228,89,1371,12,6693,108,699,34,9767,32,11616,184,341,180,4808,29,19204,100,1666,304,27507,32,6650,371,2424,242,46022,24,15527,448,3542,564,14105,98,88500,317,3191,222,120829,73,141793,644,650,1030,192857,136,225442,216,11051,556,303007,121,56210,1495,9892,1922,120839,73,312547,2330,21756,2261,127224,114,837031,3215,31151,484,1105467,188,306422,4150,7909,3183,1692920,267,1937693,469,58907,5784,783177,470,379643,7288,24520,7060,3761925,172,4298958,6702,76715,1736,668844,448,6351767,11956,154357,2611,1741779,848,9349887,14131,13907,17357,12053650,417,7747490,2347]

def sureshExample (n : ℕ) (rows : List (List ℕ)) (vals wins : List ℕ) : Prop :=
  ((Nat.Partition.distincts n).image fun p => p.parts) =
    (rows.map fun row => (row : Multiset ℕ)).toFinset ∧
  rows.map (fun row => n + row.prod) = vals ∧
  vals.filter (fun v => decide (Nat.Prime v)) = wins

def wishpool_target_prop : Prop :=
  (List.range 170).map (fun i => sureshCount (i + 1)) = sureshValues ∧
  (∀ n : ℕ, 1 ≤ n → n ≤ 170 → (0 < sureshCount n ↔ n ≠ 2)) ∧
  (∀ n : ℕ, Odd n → 3 ≤ n → n ≤ 169 →
    (max (sureshCount (n - 1)) (sureshCount (n + 1)) < sureshCount n ↔
      n ∉ ([3,5,105,165] : List ℕ))) ∧
  sureshExample 1 [[1]] [2] [2] ∧
  sureshExample 2 [[2]] [4] [] ∧
  sureshExample 7 [[7],[6,1],[5,2],[4,3],[4,2,1]] [14,13,17,19,15] [13,17,19] ∧
  sureshExample 10 [[10],[9,1],[8,2],[7,3],[6,4],[7,2,1],[6,3,1],[5,4,1],[5,3,2],[4,3,2,1]]
    [20,19,26,31,34,24,28,30,40,34] [19,31]
