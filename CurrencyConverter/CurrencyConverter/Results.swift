import UIKit

final class ResultsViewController: UIViewController {

    // MARK: - Outlets (connect these)
    @IBOutlet private weak var usdAmountLabel: UILabel!

    @IBOutlet private weak var row1Stack: UIStackView!
    @IBOutlet private weak var row2Stack: UIStackView!
    @IBOutlet private weak var row3Stack: UIStackView!
    @IBOutlet private weak var row4Stack: UIStackView!

    @IBOutlet private weak var c1NameLabel: UILabel!
    @IBOutlet private weak var c1ValueLabel: UILabel!

    @IBOutlet private weak var c2NameLabel: UILabel!
    @IBOutlet private weak var c2ValueLabel: UILabel!

    @IBOutlet private weak var c3NameLabel: UILabel!
    @IBOutlet private weak var c3ValueLabel: UILabel!

    @IBOutlet private weak var c4NameLabel: UILabel!
    @IBOutlet private weak var c4ValueLabel: UILabel!

    // MARK: - Data passed from Screen 1
    var usdAmount: Int = 0
    var results: [(Currency, Double)] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Results"
        render()
    }

    private func render() {
        usdAmountLabel.text = "Amount in USD: \(usdAmount)"

        // Hide all rows first
        [row1Stack, row2Stack, row3Stack, row4Stack].forEach { $0?.isHidden = true }

        // Rows in order
        let rows: [(UIStackView, UILabel, UILabel)] = [
            (row1Stack, c1NameLabel, c1ValueLabel),
            (row2Stack, c2NameLabel, c2ValueLabel),
            (row3Stack, c3NameLabel, c3ValueLabel),
            (row4Stack, c4NameLabel, c4ValueLabel)
        ]

        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.minimumFractionDigits = 2
        formatter.maximumFractionDigits = 2

        for (i, item) in results.prefix(4).enumerated() {
            let (currency, amount) = item
            let (stack, nameLabel, valueLabel) = rows[i]

            stack.isHidden = false
            nameLabel.text = currency.rawValue

            valueLabel.text = formatter.string(from: NSNumber(value: amount))
                ?? String(format: "%.2f", amount)
        }
    }
}

