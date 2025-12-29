type untrained = [ `Untrained ]
type trained = [ `Trained ]
type validated = [ `Validated ]

type ('inp, 'out, 'state) model = {
  id: string;
  weights: float array;
}

let init () : ('i, 'o, untrained) model = 
  { id = "m1"; weights = [||] }

let train (m : ('i, 'o, untrained) model) (data : float array) : ('i, 'o, trained) model =
  { m with weights = [| 1.0 |] }

let validate (m : ('i, 'o, trained) model) (data : float array) : ('i, 'o, validated) model =
  { m with id = m.id }

let predict (m : ('i, 'o, [< `Trained | `Validated]) model) (input : 'i) : 'o =
  failwith "inference"

let reset (m : ('i, 'o, _) model) : ('i, 'o, untrained) model =
  { m with weights = [||] }


let demo () =
  let m1 = init () in
  
  (* ОШИБКА: Нельзя вызвать predict на m1, так как статус `Untrained *)
  (* let _ = predict m1 "data" in *)

  let m2 = train m1 [|0.1|] in
  let _ = predict m2 "data" in
  
  (* ОШИБКА: Нельзя обучить уже обученную модель (тип `Trained не подходит для train) *)
  (* let _ = train m2 [|0.2|] in *)

  let m3 = validate m2 [|0.5|] in
  let _ = predict m3 "data" in ()