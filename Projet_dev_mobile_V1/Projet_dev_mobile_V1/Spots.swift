import UIKit
import FirebaseFirestore

struct SurfSpot {
    var name: String
    var description: String
    var waveHeight: String
    var waveDirection: String
    var bestSeason: String
    var skillLevel: String

    func toDictionary() -> [String: Any] {
        return [
            "nom": name,
            "description": description,
            "hauteurVagues": waveHeight,
            "directionVagues": waveDirection,
            "saison": bestSeason,
            "niveauSkills": skillLevel
        ]
    }
}
