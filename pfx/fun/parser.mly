%{
  (* Ocaml code here*)
  open Ast
%}

(**************
 * The tokens *
 **************)

(* enter tokens here, they should begin with %token *)
%token EOF PUSH POP SWAP ADD SUB MUL DIV REM SEQ EXEC GET
%token <int> INT

(******************************
 * Entry points of the parser *
 ******************************)

(* enter your %start clause here *)
%start <Ast.program> program
%type <Ast.commands> commands
%type <Ast.command> command

%%

(*************
 * The rules *
 *************)

(* list all rules composing your grammar; obviously your entry point has to be present *)

program:
  | i=INT EOF { i,[] }
  | i=INT cmds=commands EOF { i,cmds }

commands:
  | cmds=commands cmd=command { cmds @ [cmd] }
  | cmd=command { [cmd] }

command:
  | PUSH i=INT { Push i }
  | POP { Pop }
  | SWAP { Swap }
  | ADD { Add }
  | SUB { Sub }
  | MUL { Mul }
  | DIV { Div }
  | REM { Rem }
  | SEQ cmds=sequence_commands { Seq cmds }
  | EXEC { Exec }
  | GET { Get }

sequence_commands:
  | cmds=sequence_commands cmd=sequence_command { cmds @ [cmd] }
  | cmd=sequence_command { [cmd] }

sequence_command:
  | PUSH i=INT { Push i }
  | POP { Pop }
  | SWAP { Swap }
  | ADD { Add }
  | SUB { Sub }
  | MUL { Mul }
  | DIV { Div }
  | REM { Rem }
  | SEQ cmds=sequence_commands { Seq cmds }
  | GET { Get }

%%
