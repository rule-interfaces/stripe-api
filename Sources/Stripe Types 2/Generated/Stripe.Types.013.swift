public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxDeductedAtSource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: Stripe.TaxDeductedAtSource.Object
        public var periodEnd: Int64
        public var periodStart: Int64
        public var taxDeductionAccountNumber: String

        public init(id: String, periodEnd: Int64, periodStart: Int64, taxDeductionAccountNumber: String) {
            self.id = id
            self.periodEnd = periodEnd
            self.periodStart = periodStart
            self.taxDeductionAccountNumber = taxDeductionAccountNumber
            self.object = .taxDeductedAtSource
        }

        private init(id: String, object: Stripe.TaxDeductedAtSource.Object, periodEnd: Int64, periodStart: Int64, taxDeductionAccountNumber: String) {
            self.id = id
            self.object = object
            self.periodEnd = periodEnd
            self.periodStart = periodStart
            self.taxDeductionAccountNumber = taxDeductionAccountNumber
        }
    }
}

extension Stripe.TaxDeductedAtSource.Object {
    public var description: String { rawValue }
}

extension Stripe.TaxDeductedAtSource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case taxDeductedAtSource = "tax_deducted_at_source"
    }
}
