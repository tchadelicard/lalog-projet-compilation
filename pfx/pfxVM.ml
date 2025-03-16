open BasicPfx
open Utils

let compile file =
print_string ("File "^file^" is being treated!\n");
try
  let input_file = open_in file in
  let lexbuf = Lexing.from_channel input_file in
  Location.init lexbuf file;
  Lexer.examine_all lexbuf;
  print_newline ();
  close_in (input_file)
with Location.Error (msg, loc) ->
  print_string ("Error: " ^ msg ^ "\n");
  Location.print loc
  | Sys_error _ ->
  print_endline ("Can't find file '" ^ file ^ "'")

let _ = Arg.parse [] compile ""