type high_priv = High  (* Маленький epsilon *)
type low_priv = Low    (* Большой epsilon *)
type public = Pub

type 'e private_data = { vals: float array }

let add_laplace_noise : float -> 'e private_data -> high_priv private_data =
  fun _ d -> { vals = d.vals }

let release : high_priv private_data -> float array =
  fun d -> d.vals

(* Ошибка: нельзя публиковать данные с низким шумом (low_priv) *)
(* let fail_release : low_priv private_data -> float array = release *)

(**
  Реальный пример: Apple Differential Privacy. 
  Система собирает статистику (например, эмодзи), добавляя шум локально на устройстве. 
  Наш тип гарантирует, что функция отправки на сервер примет только данные после 'add_noise'.
*)