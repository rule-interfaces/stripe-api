public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxProductResourceTaxAssociationTransactionAttemptsResourceErrored: Hashable, Sendable, JSON.Coded {
        public var reason: Stripe.TaxProductResourceTaxAssociationTransactionAttemptsResourceErrored.Reason

        public init(reason: Stripe.TaxProductResourceTaxAssociationTransactionAttemptsResourceErrored.Reason) {
            self.reason = reason
        }
    }
}

extension Stripe.TaxProductResourceTaxAssociationTransactionAttemptsResourceErrored.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "another_payment_associated_with_calculation": .anotherPaymentAssociatedWithCalculation
            case "calculation_expired": .calculationExpired
            case "currency_mismatch": .currencyMismatch
            case "original_transaction_voided": .originalTransactionVoided
            case "unique_reference_violation": .uniqueReferenceViolation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anotherPaymentAssociatedWithCalculation: "another_payment_associated_with_calculation"
        case .calculationExpired: "calculation_expired"
        case .currencyMismatch: "currency_mismatch"
        case .originalTransactionVoided: "original_transaction_voided"
        case .uniqueReferenceViolation: "unique_reference_violation"
        case .other(let value): value
        }
    }
}

extension Stripe.TaxProductResourceTaxAssociationTransactionAttemptsResourceErrored {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anotherPaymentAssociatedWithCalculation
        case calculationExpired
        case currencyMismatch
        case originalTransactionVoided
        case uniqueReferenceViolation
        case other(String)
    }
}
