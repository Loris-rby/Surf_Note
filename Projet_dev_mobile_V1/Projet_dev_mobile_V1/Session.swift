
import Foundation


class Session : Codable{
    private var nomS: String
    private var DateS: String
    private var conditionS: String
    private var ProgressionS: String
    private var nbVaguesS: String
    private var descriptionS: String
    
    public init(_ nomS: String,_ DateS: String,_ conditionS: String,_ ProgressionS: String,_ nbVaguesS: String,_ descriptionS: String) {
        self.nomS = nomS
        self.DateS = DateS
        self.conditionS = conditionS
        self.ProgressionS = ProgressionS
        self.nbVaguesS = nbVaguesS
        self.descriptionS = descriptionS
    }
    public func getNomS() -> String{
        return self.nomS
    }
    public func getDateS() -> String{
        return self.DateS
    }
    public func getConditionS() -> String{
        return self.conditionS
    }
    public func getProgressionS() -> String{
        return self.ProgressionS
    }
    public func getnbVaguesS() -> String{
        return self.nbVaguesS
    }
    public func getDescriptionS() ->String{
        return self.descriptionS
    }
}
