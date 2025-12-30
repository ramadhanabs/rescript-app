// Pokemon types
type pokemonType =
  | Fire
  | Water
  | Grass
  | Electric
  | Psychic
  | Fighting
  | Flying
  | Normal
  | Bug
  | Rock
  | Ground
  | Ice
  | Dragon
  | Dark
  | Fairy
  | Steel
  | Ghost
  | Poison

// Pokemon data structure
type pokemon = {
  id: int,
  name: string,
  types: array<pokemonType>,
  image: string,
  description: string,
  hp: int,
  attack: int,
  defense: int,
  height: float,
  weight: float,
}

let typeToString = (type_: pokemonType): string => {
  switch type_ {
  | Fire => "Fire"
  | Water => "Water"
  | Grass => "Grass"
  | Electric => "Electric"
  | Psychic => "Psychic"
  | Fighting => "Fighting"
  | Flying => "Flying"
  | Normal => "Normal"
  | Bug => "Bug"
  | Rock => "Rock"
  | Ground => "Ground"
  | Ice => "Ice"
  | Dragon => "Dragon"
  | Dark => "Dark"
  | Fairy => "Fairy"
  | Steel => "Steel"
  | Ghost => "Ghost"
  | Poison => "Poison"
  }
}

let typeToColor = (type_: pokemonType): string => {
  switch type_ {
  | Fire => "#F08030"
  | Water => "#6890F0"
  | Grass => "#78C850"
  | Electric => "#F8D030"
  | Psychic => "#F85888"
  | Fighting => "#C03028"
  | Flying => "#A890F0"
  | Normal => "#A8A878"
  | Bug => "#A8B820"
  | Rock => "#B8A038"
  | Ground => "#E0C068"
  | Ice => "#98D8D8"
  | Dragon => "#7038F8"
  | Dark => "#705848"
  | Fairy => "#EE99AC"
  | Steel => "#B8B8D0"
  | Ghost => "#705898"
  | Poison => "#A040A0"
  }
}

// Mock Pokemon data
let allPokemon: array<pokemon> = [
  {
    id: 1,
    name: "Charizard",
    types: [Fire, Flying],
    image: "🔥",
    description: "A legendary Fire-type Pokémon known for breathing intense flames that can melt anything.",
    hp: 78,
    attack: 84,
    defense: 78,
    height: 1.7,
    weight: 90.5,
  },
  {
    id: 2,
    name: "Blastoise",
    types: [Water],
    image: "💧",
    description: "A powerful Water-type Pokémon that crushes its foes with its heavy body and powerful water cannons.",
    hp: 79,
    attack: 83,
    defense: 100,
    height: 1.6,
    weight: 85.5,
  },
  {
    id: 3,
    name: "Venusaur",
    types: [Grass, Poison],
    image: "🌿",
    description: "A Grass and Poison-type Pokémon with a large flower on its back that releases a soothing aroma.",
    hp: 80,
    attack: 82,
    defense: 83,
    height: 2.0,
    weight: 100.0,
  },
  {
    id: 4,
    name: "Pikachu",
    types: [Electric],
    image: "⚡",
    description: "An Electric-type Pokémon that can generate powerful electricity and store it in its cheeks.",
    hp: 35,
    attack: 55,
    defense: 40,
    height: 0.4,
    weight: 6.0,
  },
  {
    id: 5,
    name: "Alakazam",
    types: [Psychic],
    image: "🔮",
    description: "A Psychic-type Pokémon with an IQ of 5000 that can memorize anything and has powerful telekinetic abilities.",
    hp: 55,
    attack: 50,
    defense: 45,
    height: 1.5,
    weight: 48.0,
  },
  {
    id: 6,
    name: "Machamp",
    types: [Fighting],
    image: "💪",
    description: "A Fighting-type Pokémon with four powerful arms that can throw punches from all angles.",
    hp: 90,
    attack: 130,
    defense: 80,
    height: 1.6,
    weight: 130.0,
  },
  {
    id: 7,
    name: "Gengar",
    types: [Ghost, Poison],
    image: "👻",
    description: "A Ghost and Poison-type Pokémon that hides in shadows and drops room temperature by 10 degrees.",
    hp: 60,
    attack: 65,
    defense: 60,
    height: 1.5,
    weight: 40.5,
  },
  {
    id: 8,
    name: "Dragonite",
    types: [Dragon, Flying],
    image: "🐉",
    description: "A Dragon and Flying-type Pokémon known for its intelligence and ability to fly around the world in 16 hours.",
    hp: 91,
    attack: 134,
    defense: 95,
    height: 2.2,
    weight: 210.0,
  },
  {
    id: 9,
    name: "Lapras",
    types: [Water, Ice],
    image: "🧊",
    description: "A Water and Ice-type Pokémon that loves to transport people across water on its back.",
    hp: 130,
    attack: 85,
    defense: 80,
    height: 2.5,
    weight: 220.0,
  },
  {
    id: 10,
    name: "Gyarados",
    types: [Water, Flying],
    image: "🌊",
    description: "A Water and Flying-type Pokémon with a violent temper that appears during storms.",
    hp: 95,
    attack: 125,
    defense: 79,
    height: 6.5,
    weight: 235.0,
  },
  {
    id: 11,
    name: "Scizor",
    types: [Bug, Steel],
    image: "🦗",
    description: "A Bug and Steel-type Pokémon with a steel-hard body and powerful pincers.",
    hp: 70,
    attack: 130,
    defense: 100,
    height: 1.8,
    weight: 118.0,
  },
  {
    id: 12,
    name: "Umbreon",
    types: [Dark],
    image: "🌙",
    description: "A Dark-type Pokémon that evolved from exposure to the moon's waves and lurks in darkness.",
    hp: 95,
    attack: 65,
    defense: 110,
    height: 1.0,
    weight: 27.0,
  },
]

let allTypes: array<pokemonType> = [Fire, Water, Grass, Electric, Psychic]

let getPokemonById = (id: int): option<pokemon> => {
  allPokemon->Array.find(p => p.id === id)
}

let filterPokemonByType = (type_: pokemonType): array<pokemon> => {
  allPokemon->Array.filter(p => p.types->Array.includes(type_))
}

let searchPokemon = (query: string): array<pokemon> => {
  if query === "" {
    allPokemon
  } else {
    let lowerQuery = query->String.toLowerCase
    allPokemon->Array.filter(p => p.name->String.toLowerCase->String.includes(lowerQuery))
  }
}
