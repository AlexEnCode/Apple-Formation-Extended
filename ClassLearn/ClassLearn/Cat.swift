class Cat: Animal {
    var couleur: String

    init(name: String, couleur: String) {
        self.couleur = couleur
        super.init(name: name, species: "Mammifère")
    }

    override func describe() -> String {
        return "Je suis un \(name), du genre des \(species) et de couleur \(couleur)."
    }
}
