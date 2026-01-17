import UIKit

class MeteoViewController: UIViewController {

    @IBOutlet weak var cityTextField: UITextField!
    @IBOutlet weak var uvIndexLabel: UILabel!
    @IBOutlet weak var airTempLabel: UILabel!
    @IBOutlet weak var conditionLabel: UILabel!
    @IBOutlet weak var windSpeedLabel: UILabel!
    @IBOutlet weak var timeLabel: UILabel!
    @IBOutlet weak var datePicker: UIDatePicker!

    let weatherApiKey = "4ff41a5f256a47ba98461841250605"
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Fermer le clavier au tap
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture)
    }

    @objc func dismissKeyboard() {
        view.endEditing(true)
    }

    @IBAction func searchButtonTapped(_ sender: UIButton) {
        guard let city = cityTextField.text, !city.isEmpty else { return }
        let selectedDate = datePicker.date
        fetchCoordinates(for: city, selectedDate: selectedDate)
    }

    func fetchCoordinates(for city: String, selectedDate: Date) {
        let urlString = "https://api.weatherapi.com/v1/search.json?key=\(weatherApiKey)&q=\(city)"
        guard let url = URL(string: urlString) else { return }

        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data else { return }

            do {
                let decoded = try JSONDecoder().decode([Location].self, from: data)
                if let location = decoded.first {
                    self.fetchForecastWeather(lat: location.lat, lon: location.lon, date: selectedDate)
                }
            } catch {
                print("Erreur décodage coordonnée : \(error)")
            }
        }.resume()
    }

    func fetchForecastWeather(lat: Double, lon: Double, date: Date) {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let dateString = formatter.string(from: date)
        
        let urlString = "https://api.weatherapi.com/v1/forecast.json?key=\(weatherApiKey)&q=\(lat),\(lon)&dt=\(dateString)"
        guard let url = URL(string: urlString) else { return }

        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data else { return }

            do {
                let decoded = try JSONDecoder().decode(ForecastResponse.self, from: data)
                if let day = decoded.forecast.forecastday.first?.day {
                    DispatchQueue.main.async {
                        self.updateUI(with: day, for: dateString)
                    }
                }
            } catch {
                print("Erreur décodage météo forecast : \(error)")
            }
        }.resume()
    }

    func updateUI(with day: MarineDay, for dateString: String) {
        uvIndexLabel.text = " \(day.uv ?? 0)"
        airTempLabel.text = " \(day.avgtemp_c ?? 0)°C"
        windSpeedLabel.text = " \(day.maxwind_kph ?? 0) km/h"
        conditionLabel.text = " \(day.condition?.text ?? "Inconnu")"
        timeLabel.text = " \(dateString)"
    }
}
