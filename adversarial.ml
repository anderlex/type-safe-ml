type clean = [ `Clean ]
type adversarial = [ `Adv ]
type suspicious = [ `Suspicious ]

type 'origin data = { payload: float array }

type untrained = [ `Untrained ]
type trained = [ `Trained ]
type validated = [ `Validated ]

type ('inp, 'out, 'state) model = {
  id: string;
  weights: float array;
}

let load_clean : unit -> clean data = fun () -> { payload = [||] }

let generate_fgsm : ('i, 'o, trained) model -> clean data -> adversarial data =
  fun _ _ -> { payload = [|0.666|] }

let train_normal : clean data list -> (int, int, untrained) model -> (int, int, trained) model =
  fun _ _ -> failwith "..."

let train_adv : [< clean | adversarial] data list -> (int, int, untrained) model -> (int, int, trained) model =
  fun _ _ -> failwith "..."