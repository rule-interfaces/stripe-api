public import Form
public import JSON

extension Stripe.Payout {
    @frozen public struct Status: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Stripe.Payout.Status {
    public static var pending: Self { Self(rawValue: "pending") }
    public static var transit: Self { Self(rawValue: "in_transit") }
    public static var paid: Self { Self(rawValue: "paid") }
    public static var failed: Self { Self(rawValue: "failed") }
    public static var canceled: Self { Self(rawValue: "canceled") }
}

extension Stripe.Payout.Status: JSON.Coded, Form.Coded {}
