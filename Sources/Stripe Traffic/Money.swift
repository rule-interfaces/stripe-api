#if Traffic
    import Coder
    import ISO_4217
    import Money
    import Stripe

    extension Money {

        // SOURCE: https://docs.stripe.com/currencies#special-cases
        init?(stripe amount: Int64, in currency: Coder::Coder.Text<ISO.`4217`.Code>) {
            guard let code = currency.value else { return nil }
            let units: Int64 =
                switch code {
                case .isk, .ugx: amount / 100
                case .mga: amount * 100
                default: amount
                }
            self.init(minorUnits: units, currency: code)
        }
    }
#endif
