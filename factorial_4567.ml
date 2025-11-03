(* OCaml program to calculate factorial recursively *)

let rec factorial n =
  if n <= 1 then
    1
  else
    n * factorial (n - 1)

let () =
  print_endline "Factorial Calculator";
  print_endline "5! = ";
  print_int (factorial 5);
  print_newline ();
  print_endline "0! = ";
  print_int (factorial 0);
  print_newline ();
  print_endline "10! = ";
  print_int (factorial 10);
  print_newline ()