public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxAssociation: Hashable, Sendable, JSON.Coded {
        public var calculation: String
        public var id: String
        public let object: Stripe.TaxAssociation.Object
        public var paymentIntent: String
        public var taxTransactionAttempts: [Stripe.TaxProductResourceTaxAssociationTransactionAttempts]?

        public init(calculation: String, id: String, paymentIntent: String, taxTransactionAttempts: [Stripe.TaxProductResourceTaxAssociationTransactionAttempts]? = nil) {
            self.calculation = calculation
            self.id = id
            self.paymentIntent = paymentIntent
            self.taxTransactionAttempts = taxTransactionAttempts
            self.object = .taxAssociation
        }

        private init(
            calculation: String,
            id: String,
            object: Stripe.TaxAssociation.Object,
            paymentIntent: String,
            taxTransactionAttempts: [Stripe.TaxProductResourceTaxAssociationTransactionAttempts]?
        ) {
            self.calculation = calculation
            self.id = id
            self.object = object
            self.paymentIntent = paymentIntent
            self.taxTransactionAttempts = taxTransactionAttempts
        }
    }
}

extension Stripe.TaxAssociation.Object {
    public var description: String { rawValue }
}

extension Stripe.TaxAssociation {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case taxAssociation = "tax.association"
    }
}
