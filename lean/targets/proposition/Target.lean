import Mathlib.Analysis.Complex.Order
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.TensorProduct.Basis

open scoped BigOperators ComplexOrder Matrix

abbrev QutritMatrix := Matrix (Fin 3) (Fin 3) ℂ
abbrev QutritMap := QutritMatrix →ₗ[ℂ] QutritMatrix

/-- The map obtained from a finite Kraus family. -/
noncomputable def qutritKrausMap {S : Type} [Fintype S] (K : S → QutritMatrix) :
    QutritMap :=
  ∑ i : S, {
    toFun X := K i * X * (K i).conjTranspose
    map_add' X Y := by rw [Matrix.mul_add, Matrix.add_mul]
    map_smul' c X := by rw [RingHom.id_apply, Matrix.mul_smul, Matrix.smul_mul]
  }

/-- The amplification by the identity on an auxiliary matrix algebra of dimension `n`. -/
noncomputable def qutritAmplification (F : QutritMap) (n : ℕ) :
    Matrix (Fin 3 × Fin n) (Fin 3 × Fin n) ℂ →ₗ[ℂ]
      Matrix (Fin 3 × Fin n) (Fin 3 × Fin n) ℂ :=
  let basis := (Matrix.stdBasis ℂ (Fin 3) (Fin 3)).tensorProduct
    (Matrix.stdBasis ℂ (Fin n) (Fin n))
  let tensorMatrix := LinearMap.toMatrix basis basis
    (TensorProduct.map F (LinearMap.id :
      Matrix (Fin n) (Fin n) ℂ →ₗ[ℂ] Matrix (Fin n) (Fin n) ℂ))
  let reindex := Equiv.prodProdProdComm (Fin 3) (Fin 3) (Fin n) (Fin n)
  let matrixBasis := Matrix.stdBasis ℂ (Fin 3 × Fin n) (Fin 3 × Fin n)
  Matrix.toLin matrixBasis matrixBasis (Matrix.reindex reindex reindex tensorMatrix)

def qutritPositive (F : QutritMap) : Prop :=
  ∀ ⦃X : QutritMatrix⦄, X.PosSemidef → (F X).PosSemidef

def qutritCompletelyPositive (F : QutritMap) : Prop :=
  ∀ (n : ℕ) ⦃X : Matrix (Fin 3 × Fin n) (Fin 3 × Fin n) ℂ⦄,
    X.PosSemidef → (qutritAmplification F n X).PosSemidef

def qutritUnitalChannel (F : QutritMap) : Prop :=
  (qutritCompletelyPositive F ∧ ∀ X, (F X).trace = X.trace) ∧ F 1 = 1

/-- The universal weak transpose factorization in dimension three, Eq. (48). -/
def wishpool_target_prop : Prop :=
  ∀ F : QutritMap, qutritUnitalChannel F →
    ∀ (S : Type) [Fintype S] (K : S → QutritMatrix), F = qutritKrausMap K →
      ∃ P E : QutritMap, qutritPositive P ∧ qutritCompletelyPositive E ∧
        qutritKrausMap (fun i => (K i).transpose) = P.comp (F.comp E)
