type train = Train
type val_split = Val
type test = Test

type raw = Raw
type normalized = Normalized

type ('split, 'status) dataset = { data: float array }
type norm_params = { mean: float; std: float }

let load_data : unit -> (train, raw) dataset * (test, raw) dataset =
  fun () -> ({data = [||]}, {data = [||]})

(* Нормализация вычисляется ТОЛЬКО на Train *)
let compute_norm : (train, raw) dataset -> norm_params = 
  fun _ -> { mean = 0.0; std = 1.0 }

let apply_norm : norm_params -> ('s, raw) dataset -> ('s, normalized) dataset =
  fun _ d -> { data = d.data }

let train_model : (train, normalized) dataset -> ('i, 'o, untrained) model -> ('i, 'o, trained) model =
  fun _ d -> failwith "training"

(* ПРИМЕР *)
let (tr_raw, te_raw) = load_data ()
let params = compute_norm tr_raw
let tr_norm = apply_norm params tr_raw
let te_norm = apply_norm params te_raw

let model = train_model tr_norm (init ())
(* let bad_train = train_model te_norm (init ()) *) (* ОШИБКА: Test подали в train_model *)