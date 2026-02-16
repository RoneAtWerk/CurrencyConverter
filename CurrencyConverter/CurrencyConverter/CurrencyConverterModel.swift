import Foundation

enum Currency: String {
    case currency1 = "Currency 1"
    case currency2 = "Currency 2"
    case currency3 = "Currency 3"
    case currency4 = "Currency 4"
}

struct CurrencyConverterModel {
    private let rates: [Currency: Double] = [
        .currency1: 0.92,
        .currency2: 143.50,
        .currency3: 0.79,
        .currency4: 1.36
    ]

    func convert(usd: Int, selected: [Currency]) -> [(Currency, Double)] {
        selected.compactMap { c in
            guard let r = rates[c] else { return nil }
            return (c, Double(usd) * r)
        }
    }
}


