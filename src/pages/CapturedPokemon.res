@react.component
let make = () => {
  // let (capturedIds, setCapturedIds) = React.useState(_ => LocalStorage.getCapturedPokemon())
  // let (forceUpdate, setForceUpdate) = React.useState(_ => 0)
  //
  // React.useEffect(() => {
  //   // Update captured list when component mounts or forceUpdate changes
  //   setCapturedIds(_ => LocalStorage.getCapturedPokemon())
  //   None
  // }, [forceUpdate])
  //
  // let capturedPokemon =
  //   capturedIds
  //   ->Array.map(id => MockData.getPokemonById(id))
  //   ->Array.filterMap(x => x)
  //
  // let handleRelease = (pokemonId: int) => {
  //   LocalStorage.releasePokemon(pokemonId)
  //   setForceUpdate(prev => prev + 1)
  // }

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

  let capturedPokemon: array<MockData.pokemon> = [
    {
      id: 1,
      name: "Charizard",
      types: [MockData.Fire, MockData.Flying],
      image: "🔥",
      description: "A legendary Fire-type Pokémon known for breathing intense flames that can melt anything.",
      hp: 78,
      attack: 84,
      defense: 78,
      height: 1.7,
      weight: 90.5,
    },
  ]

  <div className="min-h-screen bg-claude-cream">
    <div className="max-w-6xl mx-auto px-4 py-8">
      <div className="mb-8">
        <button
          onClick={_ => RescriptReactRouter.push("/")}
          className="text-claude-orange hover:text-claude-orange-dark font-medium mb-4 transition-colors duration-150"
        >
          {React.string("← Back to Home")}
        </button>
        <h1 className="text-4xl font-semibold text-claude-charcoal mb-2">
          {React.string("My Collection")}
        </h1>
      </div>
      {Array.length(capturedPokemon) > 0
        ? <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
            {capturedPokemon
            ->Array.map(pokemon => {
              <div
                key={Int.toString(pokemon.id)}
                className="bg-claude-white border border-claude-sand rounded-xl p-6 shadow-sm hover:shadow-md transition-all duration-150"
              >
                <h3
                  className="text-xl font-semibold text-claude-charcoal text-center mb-3 cursor-pointer hover:text-claude-orange transition-colors duration-150"
                  onClick={_ => RescriptReactRouter.push(`/detail/${Int.toString(pokemon.id)}`)}
                >
                  {React.string(pokemon.name)}
                </h3>
                <div className="flex gap-2 justify-center mb-4">
                  {pokemon.types
                  ->Array.map(type_ => {
                    <span
                      key={MockData.typeToString(type_)}
                      className={`${getTypeClass(
                          type_,
                        )} text-white text-xs font-medium px-3 py-1 rounded-full`}
                    >
                      {React.string(MockData.typeToString(type_))}
                    </span>
                  })
                  ->React.array}
                </div>
                <div className="grid grid-cols-3 gap-2 text-center text-sm mb-4">
                  <div>
                    <p className="text-claude-gray-light text-xs"> {React.string("HP")} </p>
                    <p className="text-claude-charcoal font-medium">
                      {React.string(Int.toString(pokemon.hp))}
                    </p>
                  </div>
                  <div>
                    <p className="text-claude-gray-light text-xs"> {React.string("Attack")} </p>
                    <p className="text-claude-charcoal font-medium">
                      {React.string(Int.toString(pokemon.attack))}
                    </p>
                  </div>
                  <div>
                    <p className="text-claude-gray-light text-xs"> {React.string("Defense")} </p>
                    <p className="text-claude-charcoal font-medium">
                      {React.string(Int.toString(pokemon.defense))}
                    </p>
                  </div>
                </div>
                <div className="flex gap-2">
                  <button
                    onClick={_ => RescriptReactRouter.push(`/detail/${Int.toString(pokemon.id)}`)}
                    className="flex-1 bg-claude-orange hover:bg-claude-orange-dark text-white py-2 px-4 rounded-lg font-medium text-sm transition-colors duration-150"
                  >
                    {React.string("View Details")}
                  </button>
                  <button
                    // onClick={_ => handleRelease(pokemon.id)}
                    className="bg-claude-sand hover:bg-claude-sand/80 text-claude-gray py-2 px-4 rounded-lg font-medium text-sm transition-colors duration-150"
                  >
                    {React.string("Release")}
                  </button>
                </div>
              </div>
            })
            ->React.array}
          </div>
        : <div className="text-center py-16">
            <div className="text-6xl mb-6"> {React.string("🎣")} </div>
            <p className="text-2xl text-claude-gray-medium mb-4">
              {React.string("No Pokémon captured yet")}
            </p>
            <p className="text-claude-gray-medium mb-6">
              {React.string("Start your journey by capturing your first Pokémon!")}
            </p>
            <button
              onClick={_ => RescriptReactRouter.push("/list")}
              className="bg-claude-orange hover:bg-claude-orange-dark text-white px-6 py-3 rounded-xl font-medium transition-colors duration-150 shadow-md hover:shadow-lg"
            >
              {React.string("Explore Pokémon")}
            </button>
          </div>}
    </div>
  </div>
}
