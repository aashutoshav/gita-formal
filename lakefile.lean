import Lake
open Lake DSL

package gita where
  leanOptions := #[⟨`autoImplicit, false⟩]

@[default_target]
lean_lib Gita
