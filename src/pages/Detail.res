@react.component
let make = (~id: string) => {
  let (isCaptured, setIsCaptured) = React.useState(_ => false)

  let pokemon = switch Int.fromString(id) {
  | Some(pokemonId) => MockData.getPokemonById(pokemonId)
  | None => None
  }

  let handleCapture = () => {
    switch Int.fromString(id) {
    | Some(pokemonId) =>
      if isCaptured {
        // LocalStorage.releasePokemon(pokemonId)
        setIsCaptured(_ => false)
      } else {
        // LocalStorage.capturePokemon(pokemonId)
        setIsCaptured(_ => true)
      }
    | None => ()
    }
  }

  let getTypeClass = (type_: MockData.pokemonType): string => {
    switch type_ {
    | Fire => "bg-fire"
    | Water => "bg-water"
    | Grass => "bg-grass"
    | Electric => "bg-electric"
    | Psychic => "bg-psychic"
    | Fighting => "bg-fighting"
    | Flying => "bg-flying"
    | Normal => "bg-normal"
    | Bug => "bg-bug"
    | Rock => "bg-rock"
    | Ground => "bg-ground"
    | Ice => "bg-ice"
    | Dragon => "bg-dragon"
    | Dark => "bg-dark"
    | Fairy => "bg-fairy"
    | Steel => "bg-steel"
    | Ghost => "bg-ghost"
    | Poison => "bg-poison"
    }
  }

  <div className="min-h-screen bg-claude-cream">
    <div className="max-w-4xl mx-auto px-4 py-8">
      {switch pokemon {
      | None =>
        <div className="text-center py-16">
          <p className="text-2xl text-claude-gray-medium mb-6">
            {React.string("Pokémon not found")}
          </p>
          <button
            onClick={_ => RescriptReactRouter.push("/")}
            className="bg-claude-orange hover:bg-claude-orange-dark text-white px-6 py-3 rounded-xl font-medium transition-colors duration-150"
          >
            {React.string("Go to Home")}
          </button>
        </div>
      | Some(p) =>
        <>
          <button
            onClick={_ => RescriptReactRouter.push("/list")}
            className="text-claude-orange hover:text-claude-orange-dark font-medium mb-6 transition-colors duration-150"
          >
            {React.string("← Back to List")}
          </button>
          <div
            className="bg-claude-white border border-claude-sand rounded-2xl shadow-md overflow-hidden"
          >
            <div className="bg-gradient-to-br from-claude-beige to-claude-white p-12 text-center">
              <div className="text-9xl mb-4"> {React.string(p.image)} </div>
              <h1 className="text-4xl font-semibold text-claude-charcoal mb-4">
                {React.string(p.name)}
              </h1>
              <div className="flex gap-3 justify-center">
                {p.types
                ->Array.map(type_ => {
                  <span
                    key={MockData.typeToString(type_)}
                    className={`${getTypeClass(
                        type_,
                      )} text-white text-sm font-medium px-4 py-2 rounded-full`}
                  >
                    {React.string(MockData.typeToString(type_))}
                  </span>
                })
                ->React.array}
              </div>
            </div>
            <div className="p-8">
              <div className="mb-8">
                <h2 className="text-xl font-semibold text-claude-charcoal mb-3">
                  {React.string("About")}
                </h2>
                <p className="text-claude-gray-medium leading-relaxed">
                  {React.string(p.description)}
                </p>
              </div>
              <div className="mb-8">
                <h2 className="text-xl font-semibold text-claude-charcoal mb-3">
                  {React.string("Physical Attributes")}
                </h2>
                <div className="grid grid-cols-2 gap-4">
                  <div className="bg-claude-beige rounded-lg p-4">
                    <p className="text-claude-gray-light text-sm mb-1">
                      {React.string("Height")}
                    </p>
                    <p className="text-claude-charcoal text-xl font-semibold">
                      {React.string(`${Float.toString(p.height)} m`)}
                    </p>
                  </div>
                  <div className="bg-claude-beige rounded-lg p-4">
                    <p className="text-claude-gray-light text-sm mb-1">
                      {React.string("Weight")}
                    </p>
                    <p className="text-claude-charcoal text-xl font-semibold">
                      {React.string(`${Float.toString(p.weight)} kg`)}
                    </p>
                  </div>
                </div>
              </div>
              <div className="mb-8">
                <h2 className="text-xl font-semibold text-claude-charcoal mb-4">
                  {React.string("Battle Stats")}
                </h2>
                <div className="space-y-4">
                  <div>
                    <div className="flex justify-between mb-2">
                      <span className="text-claude-gray font-medium"> {React.string("HP")} </span>
                      <span className="text-claude-charcoal font-semibold">
                        {React.string(Int.toString(p.hp))}
                      </span>
                    </div>
                    <div className="w-full bg-claude-sand rounded-full h-2">
                      <div
                        className="bg-claude-orange h-2 rounded-full transition-all duration-300"
                        style={{width: `${Int.toString(p.hp)}%`}}
                      />
                    </div>
                  </div>
                  <div>
                    <div className="flex justify-between mb-2">
                      <span className="text-claude-gray font-medium">
                        {React.string("Attack")}
                      </span>
                      <span className="text-claude-charcoal font-semibold">
                        {React.string(Int.toString(p.attack))}
                      </span>
                    </div>
                    <div className="w-full bg-claude-sand rounded-full h-2">
                      <div
                        className="bg-fire h-2 rounded-full transition-all duration-300"
                        style={{width: `${Int.toString(p.attack)}%`}}
                      />
                    </div>
                  </div>
                  <div>
                    <div className="flex justify-between mb-2">
                      <span className="text-claude-gray font-medium">
                        {React.string("Defense")}
                      </span>
                      <span className="text-claude-charcoal font-semibold">
                        {React.string(Int.toString(p.defense))}
                      </span>
                    </div>
                    <div className="w-full bg-claude-sand rounded-full h-2">
                      <div
                        className="bg-water h-2 rounded-full transition-all duration-300"
                        style={{width: `${Int.toString(p.defense)}%`}}
                      />
                    </div>
                  </div>
                </div>
              </div>
              <div className="flex gap-3">
                <button
                  onClick={_ => handleCapture()}
                  className={`flex-1 py-4 rounded-xl font-semibold text-lg transition-all duration-150 shadow-md hover:shadow-lg ${isCaptured
                      ? "bg-claude-sand text-claude-gray hover:bg-claude-sand/80"
                      : "bg-claude-orange text-white hover:bg-claude-orange-dark"}`}
                >
                  {React.string(isCaptured ? "✓ Captured" : "Capture Pokémon")}
                </button>
                {isCaptured
                  ? <button
                      onClick={_ => RescriptReactRouter.push("/captured")}
                      className="px-6 py-4 rounded-xl font-medium text-lg bg-claude-white border-2 border-claude-orange text-claude-orange hover:bg-claude-beige transition-all duration-150"
                    >
                      {React.string("View Collection")}
                    </button>
                  : React.null}
              </div>
            </div>
          </div>
        </>
      }}
    </div>
  </div>
}
