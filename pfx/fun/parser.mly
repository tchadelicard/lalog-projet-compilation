%{
  (* Ocaml code here*)
  open Ast
%}

(**************
 * The tokens *
 **************)

(* enter tokens here, they should begin with %token *)
%token EOF PUSH POP SWAP ADD SUB MUL DIV REM SEQ EXEC GET APPEND ENDSEQ
%token <int> INT

(******************************
 * Entry points of the parser *
 ******************************)

(* enter your %start clause here *)
%start <Ast.program> program
%type <Ast.commands> commands
%type <Ast.command> command
%type <Ast.commands> sequence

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
  | GET { Get }
  | SEQ cmds=sequence ENDSEQ { Seq cmds }
  | EXEC { Exec }
  | APPEND { Append }
  | ADD { Add }
  | SUB { Sub }
  | MUL { Mul }
  | DIV { Div }
  | REM { Rem }

sequence:
  | cmd=command { [cmd] }
  | cmd=command cmds=sequence { cmd :: cmds }

%%
