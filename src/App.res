@react.component
let make = () => {
  let url = RescriptReactRouter.useUrl()

  switch url.path {
  | list{"detail", id, ..._} => <Detail id />
  | list{"list", ..._} => <PokemonList />
  | list{"captured", ..._} => <CapturedPokemon />
  | list{} => <Home />
  | _ => <NotFound />
  }
}
