import UIKit

class ViewController: UIViewController {

    // MARK: - Outlets
    @IBOutlet weak var usdTextField: UITextField!
    @IBOutlet weak var errorLabel: UILabel!

    @IBOutlet weak var c1Switch: UISwitch!
    @IBOutlet weak var c2Switch: UISwitch!
    @IBOutlet weak var c3Switch: UISwitch!
    @IBOutlet weak var c4Switch: UISwitch!

    let model = CurrencyConverterModel()

    override func viewDidLoad() {
        super.viewDidLoad()
        errorLabel.text = ""
        usdTextField.keyboardType = .numberPad
    }

    // MARK: - Convert Button
    @IBAction func convertTapped(_ sender: UIButton) {

        errorLabel.text = ""

        // Validate USD input
        guard let text = usdTextField.text, !text.isEmpty else {
            errorLabel.text = "Please enter USD amount."
            return
        }

        guard let usd = Int(text) else {
            errorLabel.text = "USD must be an integer."
            return
        }

        // Collect selected currencies
        var selected: [Currency] = []
        if c1Switch.isOn { selected.append(.currency1) }
        if c2Switch.isOn { selected.append(.currency2) }
        if c3Switch.isOn { selected.append(.currency3) }
        if c4Switch.isOn { selected.append(.currency4) }

        if selected.isEmpty {
            errorLabel.text = "Select at least one currency."
            return
        }

        // Perform segue and send data
        performSegue(withIdentifier: "showResults", sender: (usd, selected))
    }

    // MARK: - Send data to Results screen
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showResults" {
            let destination = segue.destination as! ResultsViewController
            let data = sender as! (Int, [Currency])

            destination.usdAmount = data.0
            destination.results = model.convert(usd: data.0, selected: data.1)
        }
    }
}


