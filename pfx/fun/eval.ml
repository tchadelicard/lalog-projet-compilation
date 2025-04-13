open Ast
open Printf

type element =
  | Int of int
  | Commands of commands

type stack = element list

let string_of_element = function
  | Int x -> string_of_int x
  | Commands cmds -> string_of_commands cmds

let string_of_stack stack = sprintf "[%s]" (String.concat ";" (List.map string_of_element stack))
let string_of_state (cmds,stack) =
  (match cmds with
   | [] -> "no command"
   | cmd::_ -> sprintf "executing %s" (string_of_command cmd))^
    (sprintf " with stack %s" (string_of_stack stack))

let rec get_nth n = function
  | [] -> None
  | hd :: tl -> if n = 0 then Some hd else get_nth (n-1) tl

(* Question 4.2 *)
let step state =
  let error msg = Error (msg, state) in
  match state with
  | [], _ -> error "Nothing to step"

  (* Stack operations *)
  | Push x :: q, stack -> Ok (q, Int(x) :: stack)
  | Pop :: _, [] -> error "Cannot pop from empty stack"
  | Pop :: q, _ :: stack -> Ok (q, stack)
  | Swap :: _, [] -> error "Cannot swap with empty stack"
  | Swap :: _, [_] -> error "Cannot swap with only one element"
  | Swap :: q, x :: y :: stack -> Ok (q, y :: x :: stack)

  (* Binary operations (Add, Sub, Mul, Div, Rem) *)
  | (Add | Sub | Mul | Div | Rem) :: _, [] -> error "The stack is empty"
  | (Add | Sub | Mul | Div | Rem) :: _, [_] -> error "Not enough elements in the stack"
  | (Add | Sub | Mul | Div | Rem) :: _, Commands(_) :: _ -> error "Cannot operate with Commands element"
  | (Add | Sub | Mul | Div | Rem) :: _, Int(_) :: Commands(_) :: _ -> error "Cannot operate with Commands element"
  | Add :: q, Int(x) :: Int(y) :: stack -> Ok (q, Int(x + y) :: stack)
  | Sub :: q, Int(x) :: Int(y) :: stack -> Ok (q, Int(y - x) :: stack)
  | Mul :: q, Int(x) :: Int(y) :: stack -> Ok (q, Int(x * y) :: stack)
  | Div :: _, Int(0) :: Int(_) :: _ -> error "Division by zero"
  | Div :: q, Int(x) :: Int(y) :: stack -> Ok (q, Int(y / x) :: stack)
  | Rem :: _, Int(0) :: Int(_) :: _ -> error "Remainder by zero"
  | Rem :: q, Int(x) :: Int(y) :: stack -> Ok (q, Int(y mod x) :: stack)

  (* Sequence and execution *)
  | Seq cmds :: q, stack -> Ok (q, Commands(cmds) :: stack)
  | Exec :: _, [] -> error "Cannot execute with empty stack"
  | Exec :: _, Int(_) :: _ -> error "Cannot execute Int element"
  | Exec :: q, Commands(cmds) :: stack -> Ok (cmds @ q, stack)

  (* Append operation *)
  | Append :: _, [] -> error "Cannot append to empty stack"
  | Append :: _, [_] -> error "Cannot append to single element"
  | Append :: _, Int(_) :: Int(_) :: _ -> error "Cannot append to Int element"
  | Append :: _, Commands(_) :: Int(_) :: _ -> error "Cannot append Commands to Int element"
  | Append :: q, Int(x) :: Commands(cmds) :: stack ->
      Ok (q, Commands([Push x] @ cmds) :: stack)
  | Append :: q, Commands(cmds1) :: Commands(cmds2) :: stack ->
      Ok (q, Commands(cmds1 @ cmds2) :: stack)

  (* Get operation *)
  | Get :: _, [] -> error "Cannot get with empty stack"
  | Get :: _, Commands(_) :: _ -> error "Cannot get with Commands element"
  | Get :: q, Int(x) :: stack ->
    if x < 0 || x >= List.length stack then
      error "Index out of bounds"
    else
      match get_nth x stack with
      | None -> error "Index out of bounds"
      | Some v -> Ok (q, v :: stack)


let eval_program (numargs, cmds) args =
  let rec execute = function
    | [], []    -> Ok None
    | [], v::_  -> Ok (Some v)
    | state ->
       begin
         printf "State: %s\n" (string_of_state state);
         match step state with
         | Ok s    -> execute s
         | Error e -> Error e
       end
  in
  if numargs = List.length args then
    let initial_args = List.map (fun x -> Int x) args in
    match execute (cmds, initial_args) with
    | Ok None -> printf "No result\n"
    | Ok(Some Int(result)) -> printf "= %i\n" result
    | Ok(Some Commands(cmds)) -> printf "= %s\n" (string_of_commands cmds)
    | Error(msg,s) -> printf "Raised error %s in state %s\n" msg (string_of_state s)
  else printf "Raised error \nMismatch between expected and actual number of args\n"
