let rec fibonacci n =
  if n <= 1 then n
  else fibonacci (n - 1) + fibonacci (n - 2)

let () =
  print_string "Enter n (0..40): ";
  flush stdout;
  try
    let n = read_int () in
    if n < 0 || n > 40 then
      print_endline "Enter an integer from 0 to 40."
    else
      Printf.printf "F(%d) = %d\n" n (fibonacci n)
  with Failure _ ->
    print_endline "Invalid integer."
