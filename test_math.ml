(* 测试数学模块 *)
let () =
  (* 导入模块 *)
  let open MathUtils in
  
  (* 基本算术运算测试 *)
  Printf.printf "基本算术运算测试:\n";
  Printf.printf "2.5 + 3.7 = %f\n" (add 2.5 3.7);
  Printf.printf "10.0 - 4.2 = %f\n" (subtract 10.0 4.2);
  Printf.printf "3.5 * 2.0 = %f\n" (multiply 3.5 2.0);
  Printf.printf "15.0 / 3.0 = %f\n" (divide 15.0 3.0);
  
  Printf.printf "\n幂运算和平方根测试:\n";
  Printf.printf "2.0^3.0 = %f\n" (power 2.0 3.0);
  Printf.printf "sqrt(16.0) = %f\n" (sqrt 16.0);
  
  Printf.printf "\n三角函数测试:\n";
  Printf.printf "sin(PI/2) = %f\n" (sin (Stdlib.pi /. 2.0));
  Printf.printf "cos(0) = %f\n" (cos 0.0);
  Printf.printf "tan(PI/4) ≈ %f\n" (tan (Stdlib.pi /. 4.0));
  
  Printf.printf "\n对数和指数函数测试:\n";
  Printf.printf "log(e) = %f\n" (log (exp 1.0));
  Printf.printf "log10(100) = %f\n" (log10 100.0);
  
  Printf.printf "\n取整函数测试:\n";
  Printf.printf "floor(3.7) = %f\n" (floor 3.7);
  Printf.printf "ceil(3.2) = %f\n" (ceil 3.2);
  
  Printf.printf "\n阶乘测试:\n";
  Printf.printf "5! = %d\n" (factorial 5);
  
  Printf.printf "\n排列组合测试:\n";
  Printf.printf "P(5,2) = %d\n" (permutation 5 2);
  Printf.printf "C(5,2) = %d\n" (combination 5 2);
  
  Printf.printf "\n随机数测试:\n";
  Printf.printf "随机浮点数: %f\n" (random_float ());
  Printf.printf "随机整数(0-10): %d\n" (random_int 10);
  Printf.printf "随机范围(1.0-5.0): %f\n" (random_range 1.0 5.0);
  
  Printf.printf "\n数值比较测试:\n";
  let x = 0.1 +. 0.2 in
  let y = 0.3 in
  Printf.printf "0.1 + 0.2 = %f, 0.3 = %f\n" x y;
  Printf.printf "approximately_equal (0.1 + 0.2) 0.3: %b\n" (approximately_equal x y);