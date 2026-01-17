import UIKit

class AjouterViewController: UIViewController {
    @IBOutlet weak var nomS: UITextField!
    @IBOutlet weak var DateS: UIDatePicker!
    @IBOutlet weak var conditionS: UISegmentedControl!
    @IBOutlet weak var ProgressionS: UISegmentedControl!
    @IBOutlet weak var nbVaguesS: UITextField!
    @IBOutlet weak var descriptionS: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
            tapGesture.cancelsTouchesInView = false
            view.addGestureRecognizer(tapGesture)
    }
    @objc func dismissKeyboard() {
        view.endEditing(true)
    }
    @IBAction func TapSurAjouter(_ sender: Any) {
        
        let laDate = DateS.date
        let formatter = DateFormatter()
        formatter.dateFormat = "dd/MM/yyyy"

        let dateEnChaine = formatter.string(from: laDate)
        
        let Listecondition = ["Excellente", "Bonne", "Moyenne", "Mauvaise"]
        let condition : String = Listecondition[conditionS.selectedSegmentIndex]
        
        let ListeProgression = ["Faible", "Moyen", "Normal", "Elevé"]
        let progression : String = ListeProgression[conditionS.selectedSegmentIndex]
        
        let nom : String = nomS.text!
        let nbVagues : String = nbVaguesS.text!
        let description : String = descriptionS.text!
        
        AppDelegate.ajouterSession(Session(nom, dateEnChaine, condition, progression, nbVagues, description))
        
    }
    
    @IBAction func TapSurSauvegarder(_ sender: Any) {
        LesSessions.ecritureJSON(AppDelegate.getToutesLesSessions())
    }
    
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
