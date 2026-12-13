import Mathlib

open scoped BigOperators

abbrev Courtiel21.Point (d : ℕ) := Fin d → ℤ
abbrev Courtiel21.Step {d : ℕ} (S : Finset (Courtiel21.Point d)) :=
  {s : Courtiel21.Point d // s ∈ S}

variable {d : ℕ} {S : Finset (Courtiel21.Point d)}

def Courtiel21.InOrthant (point : Courtiel21.Point d) : Prop :=
  ∀ i, 0 ≤ point i

/-- The list includes the initial vertex and the vertex after each step. -/
def Courtiel21.vertices (start : Courtiel21.Point d) (word : List (Courtiel21.Step S)) :
    List (Courtiel21.Point d) :=
  word.scanl (fun point step => point + step.val) start

def Courtiel21.Legal (start : Courtiel21.Point d) (word : List (Courtiel21.Step S)) : Prop :=
  ∀ point ∈ Courtiel21.vertices start word, Courtiel21.InOrthant point

def Courtiel21.endpoint (start : Courtiel21.Point d) (word : List (Courtiel21.Step S)) :
    Courtiel21.Point d :=
  word.foldl (fun point step => point + step.val) start

def Courtiel21.walkWeight (weight : Courtiel21.Step S → ℝ) (word : List (Courtiel21.Step S)) : ℝ :=
  (word.map weight).prod

/-- The coefficient for a given endpoint and length in the weighted origin series. -/
noncomputable def Courtiel21.coefficient
    (weight : Courtiel21.Step S → ℝ) (exponent : Fin d → ℕ) (n : ℕ) : ℝ := by
  classical
  exact ∑ f : Fin n → Courtiel21.Step S,
    let word := List.ofFn f
    if Courtiel21.Legal 0 word ∧ Courtiel21.endpoint 0 word = (fun i => (exponent i : ℤ))
    then Courtiel21.walkWeight weight word else 0

def Courtiel21.ScalesSeries (weight : Courtiel21.Step S → ℝ) (α : Fin d → ℝ) (β : ℝ) : Prop :=
  ∀ (exponent : Fin d → ℕ) (n : ℕ),
    Courtiel21.coefficient weight exponent n =
      (∏ i, α i ^ exponent i) * β ^ n *
        Courtiel21.coefficient (S := S) (fun _ => 1) exponent n

def Courtiel21.Central (weight : Courtiel21.Step S → ℝ) : Prop :=
  ∀ (start : Courtiel21.Point d) (first second : List (Courtiel21.Step S)),
    Courtiel21.Legal start first → Courtiel21.Legal start second →
    first.length = second.length →
    Courtiel21.endpoint start first = Courtiel21.endpoint start second →
    Courtiel21.walkWeight weight first = Courtiel21.walkWeight weight second

def Courtiel21.StepFormula (weight : Courtiel21.Step S → ℝ) (α : Fin d → ℝ) (β : ℝ) : Prop :=
  ∀ step : Courtiel21.Step S, weight step = β * ∏ i, α i ^ step.val i

/-- Conjecture 21 of Courtiel, Melczer, Mishna and Raschel. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (S : Finset (Courtiel21.Point d)) (weight : Courtiel21.Step S → ℝ),
    (∀ step, 0 < weight step) →
    ∀ (α : Fin d → ℝ) (β : ℝ), Courtiel21.ScalesSeries weight α β →
      Courtiel21.Central weight ∧ Courtiel21.StepFormula weight α β
