open Ast
open FunPfx.Ast

let generate expr =
  (* depth: number of intermediate values on the stack above the current environment frame *)
  let rec aux depth env = function
    | Const x -> [Push x]

    | Var x ->
        (match List.assoc_opt x env with
         | Some i -> [Push (depth + i); Get]
         | None -> failwith ("Unbound variable: " ^ x))

    | Binop(op, e1, e2) ->
        let e1_code = aux depth env e1 in
        let e2_code = aux (depth + 1) env e2 in
        (* Stack: [val_e2; val_e1 | env...]
           Add/Mul need Swap to get [val_e1; val_e2]
           Sub/Div/Rem work directly with [val_e2; val_e1] *)
        let op_code = match op with
          | Badd -> Add | Bsub -> Sub | Bmul -> Mul | Bdiv -> Div | Bmod -> Rem
        in
        let swap_needed = match op with
          | Badd | Bmul -> true
          | Bsub | Bdiv | Bmod -> false
        in
        e1_code @ e2_code @ (if swap_needed then [Swap] else []) @ [op_code]

    | Uminus e ->
        let e_code = aux (depth + 1) env e in
        [Push 0] @ e_code @ [Sub]

    | Fun (x, body) ->
        let new_env = (x, 0) :: List.map (fun (v, i) -> (v, i + 1)) env in
        let compiled_body = aux 0 new_env body in
        [Seq compiled_body]

    | App (e1, e2) ->
        let e1_code = aux depth env e1 in
        let e2_code = aux (depth + 1) env e2 in
        e1_code @ e2_code @ [Swap; Exec]
  in
  aux 0 [] expr