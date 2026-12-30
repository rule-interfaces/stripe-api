public import Coder
public import ISO_4217

extension Stripe {

    // SOURCE: https://docs.stripe.com/api/payment_intents/create, currency: "Three-letter ISO currency code, in lowercase."
    public static func currency(_ code: ISO.`4217`.Code) -> Coder::Coder.Text<ISO.`4217`.Code> {
        .init(code) { $0.value.lowercased() }
    }
}
