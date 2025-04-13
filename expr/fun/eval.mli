open Ast

(* Exception that may be raised on error at run time by the function eval *)
exception RuntimeError of string

type value = 
  | VInt of int
  | VClosure of string * expression * (string * value) list

(* Function that evaluates an expression in a given environment *)
val eval : (string * value) list -> expression -> value
