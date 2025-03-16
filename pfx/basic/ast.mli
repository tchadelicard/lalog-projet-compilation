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

(* The type for the list of commands *)
type commands = command list

(* The type for programs *)
type program = int * commands

(* Converting a command to a string for printing *)
val string_of_command : command -> string

(* Converting a program to a string for printing *)
val string_of_program : program -> string
