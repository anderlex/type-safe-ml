type train = Train
type val_split = Val
type test = Test

type raw = Raw
type normalized = Normalized

type ('split, 'status) dataset = { data: float array }
type norm_params = { mean: float; std: float }

type untrained = [ `Untrained ]
type trained = [ `Trained ]

type ('inp, 'out, 'state) model = {
  id: string;
  weights: float array;
}

let init () : ('i, 'o, untrained) model = 
  { id = "m1"; weights = [||] }

let load_data : unit -> (train, raw) dataset * (test, raw) dataset =
  fun () -> ({data = [|1.0; 2.0|]}, {data = [|3.0|]})

let compute_norm : (train, raw) dataset -> norm_params = 
  fun _ -> { mean = 0.0; std = 1.0 }

let apply_norm : norm_params -> ('s, raw) dataset -> ('s, normalized) dataset =
  fun _ d -> { data = d.data }

let train_model (ds : (train, normalized) dataset) (m : ('i, 'o, untrained) model) : ('i, 'o, trained) model =
  { m with weights = ds.data } (* Возвращаем модель с меткой `Trained *)

let (tr_raw, te_raw) = load_data ()
let params = compute_norm tr_raw
let tr_norm = apply_norm params tr_raw
let te_norm = apply_norm params te_raw

let model_untrained = init ()
let model_trained = train_model tr_norm model_untrained

(* ПРОВЕРКА ИНВАРИАНТОВ: 
   Следующая строка НЕ скомпилируется, так как te_norm имеет тип (test, normalized),
   а train_model требует (train, normalized). Это защищает от Data Leakage.
*)
(* let bad_model = train_model te_norm model_untrained *)