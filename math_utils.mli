(* OCaml数学函数模块接口 *)
module MathUtils : sig
  (* 基本算术运算 *)
  val add : float -> float -> float
  val subtract : float -> float -> float
  val multiply : float -> float -> float
  val divide : float -> float -> float
  
  (* 幂运算 *)
  val power : float -> float -> float
  
  (* 平方根 *)
  val sqrt : float -> float
  
  (* 绝对值 *)
  val abs : float -> float
  
  (* 最大值和最小值 *)
  val max : float -> float -> float
  val min : float -> float -> float
  
  (* 三角函数 *)
  val sin : float -> float
  val cos : float -> float
  val tan : float -> float
  
  (* 对数函数 *)
  val log : float -> float
  val log10 : float -> float
  
  (* 指数函数 *)
  val exp : float -> float
  
  (* 取整函数 *)
  val floor : float -> float
  val ceil : float -> float
  
  (* 随机数生成 *)
  val random_float : unit -> float
  val random_int : int -> int
  val random_range : float -> float -> float
  
  (* 数值比较（考虑浮点数精度） *)
  val approximately_equal : ?epsilon:float -> float -> float -> bool
  
  (* 阶乘 *)
  val factorial : int -> int
  
  (* 排列和组合 *)
  val permutation : int -> int -> int
  val combination : int -> int -> int
end