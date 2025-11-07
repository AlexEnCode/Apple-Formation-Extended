class Animal {
    var name: String
    var species: String

    init(name: String, species: String) {
        self.name = name
        self.species = species
    }

    func describe() -> String {
        return "Je suis un \(name), du genre des \(species)."
    }
}
