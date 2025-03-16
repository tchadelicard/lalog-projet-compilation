open Ast
open BasicPfx.Ast

let generate expr =
  let rec aux = function
    | Const x -> [Push x]
    | Binop(Badd, e1, e2) -> aux e1 @ aux e2 @ [Add]
    | Binop(Bsub, e1, e2) -> aux e1 @ aux e2 @ [Sub]
    | Binop(Bmul, e1, e2) -> aux e1 @ aux e2 @ [Mul]
    | Binop(Bdiv, e1, e2) -> aux e1 @ aux e2 @ [Div]
    | Binop(Bmod, e1, e2) -> aux e1 @ aux e2 @ [Rem]
    | Uminus e -> [Push 0] @ aux e @ [Sub]
    | Var _ -> failwith "Not yet supported"
  in
  aux expr
