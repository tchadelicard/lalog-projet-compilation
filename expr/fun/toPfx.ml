open Ast
open FunPfx.Ast

let generate expr =
  let rec aux env = function
    | Const x -> [Push x]

    | Var x ->
        (match List.assoc_opt x env with
         | Some i -> [Push i; Get]
         | None -> failwith ("Unbound variable: " ^ x))

    | Binop(Badd, e1, e2) -> 
        let e1_code = aux env e1 in
        let e2_code = aux (List.map (fun (v, i) -> (v, i + 1)) env) e2 in
        e1_code @ e2_code @ [Add]
    | Binop(Bsub, e1, e2) -> 
        let e2_code = aux env e2 in
        let e1_code = aux (List.map (fun (v, i) -> (v, i + 1)) env) e1 in
        e2_code @ e1_code @ [Sub]
    | Binop(Bmul, e1, e2) -> 
        let e1_code = aux env e1 in
        let e2_code = aux (List.map (fun (v, i) -> (v, i + 1)) env) e2 in
        e1_code @ e2_code @ [Mul]
    | Binop(Bdiv, e1, e2) -> 
        let e1_code = aux env e1 in
        let e2_code = aux (List.map (fun (v, i) -> (v, i + 1)) env) e2 in
        e1_code @ e2_code @ [Div]
    | Binop(Bmod, e1, e2) -> 
        let e1_code = aux env e1 in
        let e2_code = aux (List.map (fun (v, i) -> (v, i + 1)) env) e2 in
        e1_code @ e2_code @ [Rem]
    | Uminus e -> [Push 0] @ aux env e @ [Sub]

    | Fun (x, body) ->
        let new_env = (x, 0) :: List.map (fun (v, i) -> (v, i + 1)) env in
        let compiled_body = aux new_env body in
        [Seq compiled_body]

    | App (e1, e2) ->
        let compiled_arg = aux env e2 in
        let compiled_fun = aux (List.map (fun (v, i) -> (v, i + 1)) env) e1 in
        compiled_arg @ compiled_fun @ [Exec]
  in
  aux [] expr