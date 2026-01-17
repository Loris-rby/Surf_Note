import UIKit
import FirebaseFirestore

class RechercherTableViewController: UITableViewController {

    @IBOutlet weak var rechercheTF: UITextField!
    var allSpots: [SurfSpot] = []
    var filteredSpots: [SurfSpot] = []

    let db = Firestore.firestore()

    override func viewDidLoad() {
        super.viewDidLoad()
        loadSpots()

        rechercheTF.placeholder = "Rechercher un spot"
        rechercheTF.addTarget(self, action: #selector(textFieldDidChange(_:)), for: .editingChanged)

        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "SpotCell")
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture)
    }

    @objc func dismissKeyboard() {
        view.endEditing(true)
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        performSegue(withIdentifier: "showSpotDetails", sender: self)
        tableView.deselectRow(at: indexPath, animated: true)
    }

    func loadSpots() {
        db.collection("surfSpots").getDocuments { (querySnapshot, error) in
            if error == nil {
                self.allSpots = querySnapshot?.documents.compactMap { document in
                    let data = document.data()
                    guard let name = data["nom"] as? String,
                          let description = data["description"] as? String,
                          let waveHeight = data["hauteurVagues"] as? String,
                          let waveDirection = data["directionVagues"] as? String,
                          let bestSeason = data["saison"] as? String,
                          let skillLevel = data["niveauSkills"] as? String else {
                        return nil
                    }
                    return SurfSpot(name: name, description: description, waveHeight: waveHeight, waveDirection: waveDirection, bestSeason: bestSeason, skillLevel: skillLevel)
                } ?? []
                DispatchQueue.main.async {
                    self.filteredSpots = self.allSpots
                    self.tableView.reloadData()
                }
            }
        }
    }

    @objc func textFieldDidChange(_ textField: UITextField) {
        guard let searchText = textField.text?.trimmingCharacters(in: .whitespacesAndNewlines) else { return }
        if searchText.isEmpty {
            filteredSpots = allSpots
        } else {
            filteredSpots = allSpots.filter { $0.name.lowercased().contains(searchText.lowercased()) }
        }
        DispatchQueue.main.async {
            self.tableView.reloadData()
        }
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return filteredSpots.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let spot = filteredSpots[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: "SpotCell", for: indexPath)
        cell.textLabel?.text = spot.name
        cell.detailTextLabel?.text = "Hauteur des vagues : \(spot.waveHeight)"
        return cell
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showSpotDetails",
           let destinationVC = segue.destination as? DetailViewController,
           let indexPath = tableView.indexPathForSelectedRow {
            destinationVC.spot = filteredSpots[indexPath.row]
        }
    }
}
