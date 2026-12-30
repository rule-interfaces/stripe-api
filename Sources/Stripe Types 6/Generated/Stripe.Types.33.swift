public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingBillResourceInvoicingTaxesTax: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var taxBehavior: Stripe.BillingBillResourceInvoicingTaxesTax.TaxBehavior
        public var taxabilityReason: Stripe.BillingBillResourceInvoicingTaxesTax.TaxabilityReason
        public let type: Stripe.BillingBillResourceInvoicingTaxesTax.TypeValue
        public var taxRateDetails: Stripe.BillingBillResourceInvoicingTaxesTaxRateDetails?
        public var taxableAmount: Int64?

        public init(
            amount: Int64,
            taxBehavior: Stripe.BillingBillResourceInvoicingTaxesTax.TaxBehavior,
            taxabilityReason: Stripe.BillingBillResourceInvoicingTaxesTax.TaxabilityReason,
            taxRateDetails: Stripe.BillingBillResourceInvoicingTaxesTaxRateDetails? = nil,
            taxableAmount: Int64? = nil
        ) {
            self.amount = amount
            self.taxBehavior = taxBehavior
            self.taxabilityReason = taxabilityReason
            self.taxRateDetails = taxRateDetails
            self.taxableAmount = taxableAmount
            self.type = .taxRateDetails
        }

        private init(
            amount: Int64,
            taxBehavior: Stripe.BillingBillResourceInvoicingTaxesTax.TaxBehavior,
            taxabilityReason: Stripe.BillingBillResourceInvoicingTaxesTax.TaxabilityReason,
            type: Stripe.BillingBillResourceInvoicingTaxesTax.TypeValue,
            taxRateDetails: Stripe.BillingBillResourceInvoicingTaxesTaxRateDetails?,
            taxableAmount: Int64?
        ) {
            self.amount = amount
            self.taxBehavior = taxBehavior
            self.taxabilityReason = taxabilityReason
            self.type = type
            self.taxRateDetails = taxRateDetails
            self.taxableAmount = taxableAmount
        }
    }
}

extension Stripe.BillingBillResourceInvoicingTaxesTax.TaxBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exclusive": .exclusive
            case "inclusive": .inclusive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exclusive: "exclusive"
        case .inclusive: "inclusive"
        case .other(let value): value
        }
    }
}

extension Stripe.BillingBillResourceInvoicingTaxesTax.TaxabilityReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "customer_exempt": .customerExempt
            case "not_available": .notAvailable
            case "not_collecting": .notCollecting
            case "not_subject_to_tax": .notSubjectToTax
            case "not_supported": .notSupported
            case "portion_product_exempt": .portionProductExempt
            case "portion_reduced_rated": .portionReducedRated
            case "portion_standard_rated": .portionStandardRated
            case "product_exempt": .productExempt
            case "product_exempt_holiday": .productExemptHoliday
            case "proportionally_rated": .proportionallyRated
            case "reduced_rated": .reducedRated
            case "reverse_charge": .reverseCharge
            case "standard_rated": .standardRated
            case "taxable_basis_reduced": .taxableBasisReduced
            case "zero_rated": .zeroRated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customerExempt: "customer_exempt"
        case .notAvailable: "not_available"
        case .notCollecting: "not_collecting"
        case .notSubjectToTax: "not_subject_to_tax"
        case .notSupported: "not_supported"
        case .portionProductExempt: "portion_product_exempt"
        case .portionReducedRated: "portion_reduced_rated"
        case .portionStandardRated: "portion_standard_rated"
        case .productExempt: "product_exempt"
        case .productExemptHoliday: "product_exempt_holiday"
        case .proportionallyRated: "proportionally_rated"
        case .reducedRated: "reduced_rated"
        case .reverseCharge: "reverse_charge"
        case .standardRated: "standard_rated"
        case .taxableBasisReduced: "taxable_basis_reduced"
        case .zeroRated: "zero_rated"
        case .other(let value): value
        }
    }
}

extension Stripe.BillingBillResourceInvoicingTaxesTax.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.BillingBillResourceInvoicingTaxesTax {
    public enum TaxBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exclusive
        case inclusive
        case other(String)
    }
}

extension Stripe.BillingBillResourceInvoicingTaxesTax {
    public enum TaxabilityReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customerExempt
        case notAvailable
        case notCollecting
        case notSubjectToTax
        case notSupported
        case portionProductExempt
        case portionReducedRated
        case portionStandardRated
        case productExempt
        case productExemptHoliday
        case proportionallyRated
        case reducedRated
        case reverseCharge
        case standardRated
        case taxableBasisReduced
        case zeroRated
        case other(String)
    }
}

extension Stripe.BillingBillResourceInvoicingTaxesTax {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case taxRateDetails = "tax_rate_details"
    }
}
