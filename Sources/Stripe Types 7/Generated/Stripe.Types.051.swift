public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectCollectionTransfer: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var destination: Stripe.Expandable<Stripe.Account>
        public var id: String
        public var livemode: Bool
        public let object: Stripe.ConnectCollectionTransfer.Object

        public init(amount: Int64, currency: Coder::Coder.Text<ISO.`4217`.Code>, destination: Stripe.Expandable<Stripe.Account>, id: String, livemode: Bool) {
            self.amount = amount
            self.currency = currency
            self.destination = destination
            self.id = id
            self.livemode = livemode
            self.object = .connectCollectionTransfer
        }

        private init(
            amount: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            destination: Stripe.Expandable<Stripe.Account>,
            id: String,
            livemode: Bool,
            object: Stripe.ConnectCollectionTransfer.Object
        ) {
            self.amount = amount
            self.currency = currency
            self.destination = destination
            self.id = id
            self.livemode = livemode
            self.object = object
        }
    }
}

extension Stripe.ConnectCollectionTransfer.Object {
    public var description: String { rawValue }
}

extension Stripe.ConnectCollectionTransfer {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectCollectionTransfer = "connect_collection_transfer"
    }
}
