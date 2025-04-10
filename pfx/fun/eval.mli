open Ast

type element =
  | Int of int
  | Commands of commands

type stack = element list

val eval_program: Ast.program -> int list -> unit
