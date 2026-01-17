
import Foundation

class LesSessions : Encodable{
    private static var tab : [Session]=[]
    public static func getTous() ->[Session]{
        return self.tab
    }
    public static func créerLesSession(){
    }
    public static func ajouter_Session(_ nomS: String,_ DateS: String,_ conditionS: String,_ ProgressionS: String,_ nbVaguesS: String,_ descriptionS: String){
        self.tab.append(Session(nomS, DateS, conditionS, ProgressionS, nbVaguesS, descriptionS))
    }
    public static func ecritureJSON(_ toutesLesSession : [Session]){
        let leFileManager = FileManager.default
        let tabUrsDocument = leFileManager.urls(for: .documentDirectory, in: .userDomainMask)
        let urlRepDocument = tabUrsDocument.first!
        let urlFic = urlRepDocument.appendingPathComponent("Sessions.json")
                                                           

        let objJSONEncodeur = JSONEncoder()
        let donneeAsauvegarderEnJSON = try? objJSONEncodeur.encode(toutesLesSession)

        leFileManager.createFile(atPath: urlFic.path, contents: donneeAsauvegarderEnJSON, attributes: nil)
        exit (0)
    }
    
    public static func chargementJSON()-> [Session] {
        var tousLesMessages : [Session] = []
        let url =
        FileManager.default.urls(for: .documentDirectory,in: .userDomainMask).first!.appendingPathComponent("Sessions.json")
        if FileManager.default.fileExists(atPath: url.path){

            tousLesMessages = loadJSON(uneURL : url)!
        }
            else {
                print("Le fichier n'existe pas")
        }
        return tousLesMessages
    }
    private static func loadJSON (uneURL : URL) ->[Session]?{
        do {
                let data = try Data(contentsOf: uneURL)
                let decoder = JSONDecoder()
            let lesMessagesDécodés = try decoder.decode([Session].self, from: data)
                return lesMessagesDécodés
            } catch {
                print ("error: \(error)")
            }
            
            return nil
        }
}
