@react.component
let make = () => {
  let (searchQuery, setSearchQuery) = React.useState(_ => "")
  let (selectedType, setSelectedType) = React.useState(_ => None)

  let handleSearch = evt => {
    let value = ReactEvent.Form.target(evt)["value"]
    setSearchQuery(_ => value)
  }

  let handleTypeClick = (type_: MockData.pokemonType) => {
    setSelectedType(prev =>
      switch prev {
      | Some(t) if t === type_ => None
      | _ => Some(type_)
      }
    )
  }

  let navigateToList = () => {
    let path = switch selectedType {
    | Some(type_) => `/list?type=${MockData.typeToString(type_)}`
    | None => searchQuery !== "" ? `/list?search=${searchQuery}` : "/list"
    }
    RescriptReactRouter.push(path)
  }

  let getTypeClass = (type_: MockData.pokemonType): string => {
    switch type_ {
    | Fire => "bg-fire"
    | Water => "bg-water"
    | Grass => "bg-grass"
    | Electric => "bg-electric"
    | Psychic => "bg-psychic"
    | _ => "bg-claude-orange"
    }
  }

  <div className="min-h-screen bg-claude-cream">
    <div className="max-w-3xl mx-auto px-4 py-12">
      <div className="text-center mb-12">
        <h1 className="text-5xl font-semibold mb-4 text-claude-charcoal">
          {React.string("PokéDeck")}
        </h1>
        <p className="text-lg text-claude-gray-medium leading-relaxed">
          {React.string("Discover, capture, and collect your favorite Pokémon")}
        </p>
      </div>
      <div className="mb-8">
        <input
          type_="text"
          placeholder="Search for a Pokémon..."
          value={searchQuery}
          onChange={handleSearch}
          onKeyDown={evt =>
            if ReactEvent.Keyboard.key(evt) === "Enter" {
              navigateToList()
            }}
          className="w-full px-5 py-4 text-base rounded-3xl border border-claude-sand bg-claude-white text-claude-charcoal focus:outline-none focus:border-claude-orange focus:ring-2 focus:ring-claude-orange/20 transition-all duration-150 shadow-sm"
        />
      </div>
      <div className="mb-10">
        <h2 className="text-xl font-semibold mb-4 text-claude-charcoal">
          {React.string("Browse by Type")}
        </h2>
        <div className="grid grid-cols-5 gap-3">
          {MockData.allTypes
          ->Array.map(type_ => {
            let isSelected = switch selectedType {
            | Some(t) => t === type_
            | None => false
            }

            let bgClass = if isSelected {
              getTypeClass(type_)
            } else {
              "bg-claude-white hover:bg-claude-beige"
            }

            let textClass = if isSelected {
              "text-white"
            } else {
              "text-claude-gray"
            }

            <button
              key={MockData.typeToString(type_)}
              onClick={_ => handleTypeClick(type_)}
              className={`${bgClass} ${textClass} px-4 py-3 rounded-xl font-medium text-sm transition-all duration-150 border border-claude-sand shadow-sm`}
            >
              {React.string(MockData.typeToString(type_))}
            </button>
          })
          ->React.array}
        </div>
      </div>
      <div className="text-center">
        <button
          onClick={_ => navigateToList()}
          className="bg-claude-orange hover:bg-claude-orange-dark text-white px-8 py-3 rounded-xl font-medium text-base transition-all duration-150 shadow-md hover:shadow-lg"
        >
          {React.string("View All Pokémon")}
        </button>
      </div>
      <div className="text-center mt-6">
        <a
          href="/captured"
          onClick={evt => {
            ReactEvent.Mouse.preventDefault(evt)
            RescriptReactRouter.push("/captured")
          }}
          className="text-base font-medium text-claude-orange hover:text-claude-orange-dark transition-colors duration-150"
        >
          {React.string("View Captured Pokémon →")}
        </a>
      </div>
    </div>
  </div>
}
