%{
  (* Ocaml code here*)
  open Ast
%}

(**************
 * The tokens *
 **************)

(* enter tokens here, they should begin with %token *)
%token EOF PUSH POP SWAP ADD SUB MUL DIV REM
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

%%
