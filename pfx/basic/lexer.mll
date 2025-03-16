{
  open Utils

  type token =
    | INT of int
    | PUSH
    | POP
    | SWAP
    | ADD
    | SUB
    | MUL
    | DIV
    | REM
    | EOF

  let print_token = function
    | INT n -> print_int n
    | PUSH -> print_string "PUSH"
    | POP -> print_string "POP"
    | SWAP -> print_string "SWAP"
    | ADD -> print_string "ADD"
    | SUB -> print_string "SUB"
    | MUL -> print_string "MUL"
    | DIV -> print_string "DIV"
    | REM -> print_string "REM"
    | EOF -> print_string "EOF"

  let mk_int nb loc =
    try INT (int_of_string nb)
    with Failure _ ->
      raise (Location.Error ((Printf.sprintf "Illegal integer '%s': " nb), loc))
}

let newline = (['\n' '\r'] | "\r\n")
let blank = [' ' '\014' '\t' '\012']
let not_newline_char = [^ '\n' '\r']
let digit = ['0'-'9']

rule token = parse
  (* newlines *)
  | newline                 { Location.incr_line lexbuf; token lexbuf }
  (* blanks *)
  | blank +                 { token lexbuf }
  (* end of file *)
  | eof                     { EOF }
  (* comments *)
  | "--" not_newline_char*  { token lexbuf }
  (* integers *)
  | '-'? digit+ as nb       { mk_int nb (Location.curr lexbuf) }
  (* commands  *)
  | "push"                  { PUSH }
  | "pop"                   { POP }
  | "swap"                  { SWAP }
  | "add"                   { ADD }
  | "sub"                   { SUB }
  | "mul"                   { MUL }
  | "div"                   { DIV }
  | "rem"                   { REM }
  (* illegal characters *)
  | _ as c  { raise (Location.Error(Printf.sprintf "Illegal character '%c': " c, Location.curr lexbuf)) }
{
  let rec examine_all lexbuf =
    let result = token lexbuf in
    print_token result;
    print_string " ";
    match result with
    | EOF -> ()
    | _   -> examine_all lexbuf
}
