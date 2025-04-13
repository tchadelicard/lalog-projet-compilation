(* The type of the commands for the stack machine *)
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

(* The type for the list of commands *)
and commands = command list

(* The type for programs *)
type program = int * commands

(* Converting a command to a string for printing *)
val string_of_command : command -> string

val string_of_commands : commands -> string

(* Converting a program to a string for printing *)
val string_of_program : program -> string
