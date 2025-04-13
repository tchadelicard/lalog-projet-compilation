open Ast

exception RuntimeError of string

type value = 
  | VInt of int
  | VClosure of string * expression * (string * value) list

let rec eval env = function
  | Const c -> VInt c
  | Var v -> 
      (try List.assoc v env 
       with Not_found -> raise(RuntimeError("Unbound variable "^v)))
  | Binop(op,e1,e2) ->
     begin
       let v1 = match eval env e1 with
         | VInt n -> n
         | _ -> raise(RuntimeError("Integer expected"))
       in
       let v2 = match eval env e2 with
         | VInt n -> n
         | _ -> raise(RuntimeError("Integer expected"))
       in
       match op, v2 with
       | (Bdiv | Bmod), 0 -> raise(RuntimeError("division by zero"))
       | _, _ -> VInt((BinOp.eval op) v1 v2)
     end
  | Uminus e -> 
      (match eval env e with
       | VInt n -> VInt(-n)
       | _ -> raise(RuntimeError("Integer expected")))
  | Fun(x, body) -> VClosure(x, body, env)
  | App(e1, e2) ->
      let f = eval env e1 in
      let arg = eval env e2 in
      match f with
      | VClosure(param, body, closure_env) ->
          eval ((param, arg) :: closure_env) body
      | _ -> raise(RuntimeError("Function expected"))
