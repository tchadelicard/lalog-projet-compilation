open Ast
open Printf

let string_of_stack stack = sprintf "[%s]" (String.concat ";" (List.map string_of_int stack))

let string_of_state (cmds,stack) =
  (match cmds with
   | [] -> "no command"
   | cmd::_ -> sprintf "executing %s" (string_of_command cmd))^
    (sprintf " with stack %s" (string_of_stack stack))

(* Question 4.2 *)
let step state =
  let error msg = Error (msg, state) in
  match state with
  | [], _ -> error "Nothing to step"

  (* Valid configurations *)
  | Push x :: q, stack -> Ok (q, x :: stack)
  | Pop :: q, _ :: stack -> Ok (q, stack)
  | Swap :: q, x :: y :: stack -> Ok (q, y :: x :: stack)
  | Add :: q, x :: y :: stack -> Ok (q, (x + y) :: stack)
  | Sub :: q, x :: y :: stack -> Ok (q, (y - x) :: stack)
  | Mul :: q, x :: y :: stack -> Ok (q, (x * y) :: stack)
  | Div :: q, x :: y :: stack when x <> 0 -> Ok (q, (y / x) :: stack)
  | Rem :: q, x :: y :: stack when x <> 0 -> Ok (q, (y mod x) :: stack)

  (* Error cases *)
  | Div :: _, x :: _ :: _ when x = 0 -> error "Division by zero"
  | Rem :: _, x :: _ :: _ when x = 0 -> error "Remainder by zero"

  (* Not enough arguments *)
  | (Pop | Swap | Add | Sub | Mul | Div | Rem) :: _, [] -> error "The stack is empty"
  | (Swap | Add | Sub | Mul | Div | Rem) :: _, [_] -> error "Not enough elements in the stack"

  (* Catch-all for unhandled cases *)
  | _ -> error "Invalid state"

let eval_program (numargs, cmds) args =
  let rec execute = function
    | [], []    -> Ok None
    | [], v::_  -> Ok (Some v)
    | state ->
       begin
         match step state with
         | Ok s    -> execute s
         | Error e -> Error e
       end
  in
  if numargs = List.length args then
    match execute (cmds,args) with
    | Ok None -> printf "No result\n"
    | Ok(Some result) -> printf "= %i\n" result
    | Error(msg,s) -> printf "Raised error %s in state %s\n" msg (string_of_state s)
  else printf "Raised error \nMismatch between expected and actual number of args\n"
