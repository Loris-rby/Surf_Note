import UIKit

class SessionCardCell: UICollectionViewCell {
    @IBOutlet weak var spotLabel: UILabel!
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var conditionsLabel: UILabel!
    @IBOutlet weak var ressentiLabel: UILabel!
    @IBOutlet weak var dureeLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        // Je met des petits paramètre permettant de rendre les cellules plus jolies
        
        contentView.backgroundColor = .white
        contentView.layer.cornerRadius = 12
        contentView.layer.masksToBounds = true

        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.1
        layer.shadowOffset = CGSize(width: 0, height: 2)
        layer.shadowRadius = 4
        layer.masksToBounds = false
    }

}
