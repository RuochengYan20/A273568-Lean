namespace Sun273568.Quad

/-- Balanced binary tree for O(log N) kernel lookup with minimal import footprint. -/
inductive BTree (α : Type) where
  | leaf (v : α)
  | node (l r : BTree α)

def BTree.get {α : Type} : Nat → Nat → BTree α → α
  | _, _, .leaf v => v
  | 0, _, .node l _ => l.get 0 0
  | d + 1, k, .node l r =>
    if k.testBit d then r.get d k else l.get d k

end Sun273568.Quad
