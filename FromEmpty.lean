import Lean
import Lean.Replay
set_option autoImplicit false
set_option warningAsError true
open Lean

/-- Treat the imported environment as data only. No imports are supplied to the
    kernel environment that rechecks the dependency closure. -/
def main : IO Unit := do
  initSearchPath (← findSysroot)
  let m := `Frontier.RudolphProof10.Proofs
  let src ← importModules #[{module := m}] {} (trustLevel := 0) (level := .private)
  let targets := #[(`Frontier.RudolphProof10.rudolph, `Frontier.RudolphSmooth.Rudolph),
                   (`Frontier.RudolphProof10.independent, `Frontier.RudolphProof10.Independence_Stmt)]
  let allowed := [`propext, `Quot.sound, `Classical.choice]
  let mut todo := targets.map Prod.fst
  let mut data : Std.HashMap Name ConstantInfo := {}
  let mut axioms : NameSet := {}
  let mut generated := 0
  let mut names : NameSet := {}
  while !todo.isEmpty do
    let n := todo.back!
    todo := todo.pop
    if data.contains n then continue
    let some ci := src.find? n | throw <| IO.userError s!"Missing input {n}"
    unless ci.name == n do throw <| IO.userError s!"Mismatched name {n}"
    if ci.isUnsafe || ci.isPartial then throw <| IO.userError s!"Unsafe or partial dependency {n}"
    data := data.insert n ci
    if let some i := src.getModuleIdxFor? n then
      names := names.insert src.header.moduleNames[i.toNat]!
    match ci with
    | .axiomInfo _ =>
      unless allowed.contains n do throw <| IO.userError s!"Unapproved axiom {n}"
      IO.println s!"Axiom {n} : {ci.type}"
      axioms := axioms.insert n
    | .inductInfo info => todo := todo ++ info.all.toArray
    | .ctorInfo _ | .recInfo _ => generated := generated + 1
    | _ => pure ()
    for child in ci.getUsedConstantsAsSet do
      unless data.contains child do todo := todo.push child
  for n in allowed do
    unless axioms.contains n do throw <| IO.userError s!"Unexpectedly absent axiom {n}"
  let base := (← mkEmptyEnvironment).toKernelEnv
  for (n,_) in data do
    if (base.find? n).isSome then throw <| IO.userError s!"Prematurely available {n}"
  IO.println s!"Input closure of both conclusions: {data.size} constants from {names.size} modules, including {generated} constructors and recursors, {axioms.size} axioms."
  IO.println "Starting from an empty kernel environment."
  (← IO.getStdout).flush
  let checked ← base.replay data
  for (n,ci) in data do
    let some c := checked.find? n | throw <| IO.userError s!"Unchecked {n}"
    unless c.type == ci.type && c.levelParams == ci.levelParams &&
      c.value? (allowOpaque := true) == ci.value? (allowOpaque := true) do
      throw <| IO.userError s!"Rechecked declaration differs at {n}"
  for (n, t) in targets do
    let some (.thmInfo h) := checked.find? n | throw <| IO.userError s!"Missing theorem {n}"
    unless h.type == mkConst t do throw <| IO.userError s!"Wrong type for {n}"
    IO.println s!"Checked {n} : {t}"
  IO.println "FROM_EMPTY_PASS"
