type command =
  | Push of int
  | Pop
  | Swap
  | Add
  | Sub
  | Mul
  | Div
  | Rem
  | Seq of commands
  | Exec
  | Get
  | Append

and commands = command list

type program = int * commands

let rec string_of_command = function
  | Push(x) -> "push " ^ string_of_int x
  | Pop -> "pop"
  | Swap -> "swap"
  | Add -> "add"
  | Sub -> "sub"
  | Mul -> "mul"
  | Div -> "div"
  | Rem -> "rem"
  | Seq(cmds) -> "seq " ^ string_of_commands cmds ^ " endseq"
  | Exec -> "exec"
  | Get -> "get"
  | Append -> "append"
and string_of_commands cmds =
  let rec aux = function
    | [] -> ""
    | [cmd] -> string_of_command cmd
    | cmd::rest -> string_of_command cmd ^ " " ^ aux rest
  in aux cmds

let string_of_program (args, cmds) = Printf.sprintf "%i args: %s\n" args (string_of_commands cmds)

