@react.component
let make = () => {
  let url = RescriptReactRouter.useUrl()
  let (currentPage, setCurrentPage) = React.useState(_ => 1)
  let itemsPerPage = 6

  // Parse query params
  let searchQuery =
    url.search
    ->String.split("&")
    ->Array.reduce("", (acc, param) => {
      if param->String.startsWith("search=") {
        param->String.sliceToEnd(~start=7)
      } else {
        acc
      }
    })

  let typeFilter =
    url.search
    ->String.split("&")
    ->Array.reduce(None, (acc, param) => {
      if param->String.startsWith("type=") {
        let typeStr = param->String.sliceToEnd(~start=5)
        switch typeStr {
        | "Fire" => Some(MockData.Fire)
        | "Water" => Some(MockData.Water)
        | "Grass" => Some(MockData.Grass)
        | "Electric" => Some(MockData.Electric)
        | "Psychic" => Some(MockData.Psychic)
        | _ => acc
        }
      } else {
        acc
      }
    })

  // Filter Pokemon
  let filteredPokemon = switch (searchQuery, typeFilter) {
  | ("", None) => MockData.allPokemon
  | (query, None) => MockData.searchPokemon(query)
  | ("", Some(type_)) => MockData.filterPokemonByType(type_)
  | (query, Some(type_)) =>
    MockData.searchPokemon(query)->Array.filter(p => p.types->Array.includes(type_))
  }

  // Pagination
  let totalPages =
    Math.ceil(
      Int.toFloat(Array.length(filteredPokemon)) /. Float.fromInt(itemsPerPage),
    )->Float.toInt
  let startIndex = (currentPage - 1) * itemsPerPage
  let endIndex = startIndex + itemsPerPage
  let currentPokemon = filteredPokemon->Array.slice(~start=startIndex, ~end=endIndex)

  let handlePageChange = (page: int) => {
    setCurrentPage(_ => page)
    // Scroll to top
    %raw(`window.scrollTo({ top: 0, behavior: 'smooth' })`)
  }

  let makeRange = (start: int, end: int): array<int> => {
    Array.fromInitializer(~length=end - start, i => start + i)
  }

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
          {React.string("Pokémon Collection")}
        </h1>
        <p className="text-claude-gray-medium">
          {React.string(
            `Showing ${Int.toString(Array.length(currentPokemon))} of ${Int.toString(
                Array.length(filteredPokemon),
              )} Pokémon`,
          )}
        </p>
      </div>
      {Array.length(currentPokemon) > 0
        ? <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6 mb-8">
            {currentPokemon
            ->Array.map(pokemon => {
              <div
                key={Int.toString(pokemon.id)}
                onClick={_ => RescriptReactRouter.push(`/detail/${Int.toString(pokemon.id)}`)}
                className="bg-claude-white border border-claude-sand rounded-xl p-6 shadow-sm hover:shadow-md transition-all duration-150 cursor-pointer hover:border-claude-orange/30"
              >
                <div className="text-6xl text-center mb-4"> {React.string(pokemon.image)} </div>
                <h3 className="text-xl font-semibold text-claude-charcoal text-center mb-3">
                  {React.string(pokemon.name)}
                </h3>
                <div className="flex gap-2 justify-center mb-4">
                  {pokemon.types
                  ->Array.map(type_ => {
                    let bgClass = switch type_ {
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

                    <span
                      key={MockData.typeToString(type_)}
                      className={`${bgClass} text-white text-xs font-medium px-3 py-1 rounded-full`}
                    >
                      {React.string(MockData.typeToString(type_))}
                    </span>
                  })
                  ->React.array}
                </div>
                <div className="grid grid-cols-3 gap-2 text-center text-sm">
                  <div>
                    <p className="text-claude-gray-light text-xs"> {"HP"->React.string} </p>
                    <p className="text-claude-charcoal font-medium">
                      {React.string(Int.toString(pokemon.hp))}
                    </p>
                  </div>
                  <div>
                    <p className="text-claude-gray-light text-xs"> {"Attack"->React.string} </p>
                    <p className="text-claude-charcoal font-medium">
                      {React.string(Int.toString(pokemon.attack))}
                    </p>
                  </div>
                  <div>
                    <p className="text-claude-gray-light text-xs"> {"Defense"->React.string} </p>
                    <p className="text-claude-charcoal font-medium">
                      {React.string(Int.toString(pokemon.defense))}
                    </p>
                  </div>
                </div>
              </div>
            })
            ->React.array}
          </div>
        : <div className="text-center py-16">
            <p className="text-xl text-claude-gray-medium"> {React.string("No Pokémon found")} </p>
            <button
              onClick={_ => RescriptReactRouter.push("/")}
              className="mt-4 text-claude-orange hover:text-claude-orange-dark font-medium"
            >
              {React.string("Go back to search")}
            </button>
          </div>}
      {totalPages > 1
        ? <div className="flex justify-center items-center gap-2">
            <button
              onClick={_ => handlePageChange(currentPage - 1)}
              disabled={currentPage === 1}
              className="px-4 py-2 rounded-lg bg-claude-white border border-claude-sand text-claude-gray font-medium disabled:opacity-40 disabled:cursor-not-allowed hover:bg-claude-beige transition-colors duration-150"
            >
              {React.string("Previous")}
            </button>
            {makeRange(1, totalPages + 1)
            ->Array.map(page => {
              let isActive = page === currentPage
              let bgClass = if isActive {
                "bg-claude-orange text-white"
              } else {
                "bg-claude-white text-claude-gray hover:bg-claude-beige"
              }

              <button
                key={Int.toString(page)}
                onClick={_ => handlePageChange(page)}
                className={`${bgClass} px-4 py-2 rounded-lg border border-claude-sand font-medium transition-colors duration-150`}
              >
                {React.string(Int.toString(page))}
              </button>
            })
            ->React.array}
            <button
              onClick={_ => handlePageChange(currentPage + 1)}
              disabled={currentPage === totalPages}
              className="px-4 py-2 rounded-lg bg-claude-white border border-claude-sand text-claude-gray font-medium disabled:opacity-40 disabled:cursor-not-allowed hover:bg-claude-beige transition-colors duration-150"
            >
              {React.string("Next")}
            </button>
          </div>
        : React.null}
    </div>
  </div>
}
