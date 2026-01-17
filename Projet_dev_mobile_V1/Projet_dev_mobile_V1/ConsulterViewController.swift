import UIKit

class ConsulterViewController: UIViewController, UICollectionViewDelegate, UICollectionViewDataSource {
    
    @IBOutlet weak var collectionView: UICollectionView!
    
    var sessions: [Session] = [] // tableau de sessions

    override func viewDidLoad() {
        super.viewDidLoad()

        collectionView.delegate = self
        collectionView.dataSource = self

        loadSessions()
        
        

    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if let layout = collectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.itemSize = CGSize(width: view.frame.width - 32, height: 150)

        }
    }
    
    


    func loadSessions() {
            sessions = LesSessions.chargementJSON()
            collectionView.reloadData()
        }

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return sessions.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "SessionCardCell", for: indexPath) as! SessionCardCell
        let session = sessions[indexPath.row]
        
        cell.spotLabel.text = session.getNomS()
        cell.dateLabel.text = session.getDateS()
        cell.conditionsLabel.text = "Conditions : \(session.getConditionS())"
        cell.ressentiLabel.text = "Progression : \(session.getProgressionS())"
        cell.dureeLabel.text = "Vagues : \(session.getnbVaguesS())"
        return cell
    }
}
