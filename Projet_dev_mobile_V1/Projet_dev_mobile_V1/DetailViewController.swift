import UIKit

class DetailViewController: UIViewController {
    var spot: SurfSpot?

    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var waveHeightLabel: UILabel!
    @IBOutlet weak var waveDirectionLabel: UILabel!
    @IBOutlet weak var bestSeasonLabel: UILabel!
    @IBOutlet weak var skillLevelLabel: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

    private func setupUI() {
        guard let spot = spot else { return }
        nameLabel.text = spot.name
        descriptionLabel.text = spot.description
        waveHeightLabel.text = " \(spot.waveHeight)"
        waveDirectionLabel.text = " \(spot.waveDirection)"
        bestSeasonLabel.text = " \(spot.bestSeason)"
        skillLevelLabel.text = " \(spot.skillLevel)"
    }
}
