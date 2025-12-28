type untrained = Untrained
type trained = Trained
type validated = Validated

type ('inp, 'out, 'state) model = {
  id: string;
  weights: float array;
}

let init : unit -> ('i, 'o, untrained) model = 
  fun () -> { id = "m1"; weights = [||] }

let train : ('i, 'o, untrained) model -> float array -> ('i, 'o, trained) model =
  fun m _data -> { m with weights = [|1.0|] }

let validate : ('i, 'o, trained) model -> float array -> ('i, 'o, validated) model =
  fun m _data -> m

let predict : ('i, 'o, [< trained | validated]) model -> 'i -> 'o =
  fun _m _input -> (* реализация *) failwith "inference"

let reset : ('i, 'o, 'any) model -> ('i, 'o, untrained) model =
  fun m -> { m with weights = [||] }

(* ПРОВЕРКИ *)
let m = init ()
(* let _ = predict m "input" *) (* ОШИБКА: ожидается trained/validated, получено untrained *)
let m_t = train m [||]
(* let _ = train m_t [||] *)   (* ОШИБКА: train ждет untrained. Нельзя переобучить без reset *)
let m_v = validate m_t [||]
let res = predict m_v "input"  (* OK *)