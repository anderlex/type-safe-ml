type clean = Clean
type adversarial = Adv
type suspicious = Suspicious

type 'origin data = { payload: float array }

let load_clean : unit -> clean data = fun () -> { payload = [||] }

(* Генерация требует обученную модель *)
let generate_fgsm : ('i, 'o, trained) model -> clean data -> adversarial data =
  fun _ _ -> { payload = [|0.666|] }

(* Обычное обучение *)
let train_normal : clean data list -> (int, int, untrained) model -> (int, int, trained) model =
  fun _ _ -> failwith "..."

(* Adversarial training принимает оба типа *)
let train_adv : [< clean | adversarial] data list -> (int, int, untrained) model -> (int, int, trained) model =
  fun _ _ -> failwith "..."

(** BONUS: Data Poisoning protection.
  Мы можем добавить тип 'VerifiedSource и требовать его для обучения.
  type verified = Verified
  type unverified = Unverified
  let train_safe : (clean, verified) data list -> ...
*)