(* Типы для размерностей (Peano numbers) *)
type z = Z
type 'n s = S of 'n

(* GADT для тензора, параметризованного размерностями *)
type (_, _) tensor =
  | Scalar : float -> (z, z) tensor
  | Vector : int -> (z, 'n) tensor
  | Matrix : int * int -> ('rows, 'cols) tensor

(* GADT для слоев: Layer<InRows, InCols, OutRows, OutCols> *)
type (_, _, _, _) layer =
  | Dense : { in_dim: 'i; out_dim: 'o } -> ('b, 'i, 'b, 'o) layer
  | Relu : ('b, 'f, 'b, 'f) layer
  | Dropout : float -> ('b, 'f, 'b, 'f) layer

(* Композиция слоев *)
type (_, _, _, _) pipeline =
  | Base : ('bi, 'ii, 'bo, 'oo) layer -> ('bi, 'ii, 'bo, 'oo) pipeline
  | Chain : ('bi, 'ii, 'bt, 'it) pipeline * ('bt, 'it, 'bo, 'oo) layer -> ('bi, 'ii, 'bo, 'oo) pipeline

(* Примеры *)
let layer1 = Dense { in_dim = 784; out_dim = 128 }
let layer2 = Relu
let layer3 = Dense { in_dim = 128; out_dim = 10 }

(* Корректная сборка: 784 -> 128 -> 128 -> 10 *)
let model = Chain (Chain (Base layer1, layer2), layer3)

(* ОШИБКА КОМПИЛЯЦИИ: Попытка соединить 128 и 256
   let bad_model = Chain (Base layer1, Dense {in_dim = 256; out_dim = 10})
   Тип 'it (128) не совпадает с типом входа следующего слоя (256).
*)