public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxProductResourceCustomerDetails: Hashable, Sendable, JSON.Coded {
        public var taxIds: [Stripe.TaxProductResourceCustomerDetailsResourceTaxId]
        public var taxabilityOverride: Stripe.TaxProductResourceCustomerDetails.TaxabilityOverride
        public var address: Stripe.TaxProductResourcePostalAddress?
        public var addressSource: Stripe.TaxProductResourceCustomerDetails.AddressSource?
        public var ipAddress: String?

        public init(
            taxIds: [Stripe.TaxProductResourceCustomerDetailsResourceTaxId],
            taxabilityOverride: Stripe.TaxProductResourceCustomerDetails.TaxabilityOverride,
            address: Stripe.TaxProductResourcePostalAddress? = nil,
            addressSource: Stripe.TaxProductResourceCustomerDetails.AddressSource? = nil,
            ipAddress: String? = nil
        ) {
            self.taxIds = taxIds
            self.taxabilityOverride = taxabilityOverride
            self.address = address
            self.addressSource = addressSource
            self.ipAddress = ipAddress
        }
    }
}

extension Stripe.TaxProductResourceCustomerDetails.AddressSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "billing": .billing
            case "shipping": .shipping
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .billing: "billing"
        case .shipping: "shipping"
        case .other(let value): value
        }
    }
}

extension Stripe.TaxProductResourceCustomerDetails.TaxabilityOverride {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "customer_exempt": .customerExempt
            case "none": .none
            case "reverse_charge": .reverseCharge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customerExempt: "customer_exempt"
        case .none: "none"
        case .reverseCharge: "reverse_charge"
        case .other(let value): value
        }
    }
}

extension Stripe.TaxProductResourceCustomerDetails {
    public enum AddressSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case billing
        case shipping
        case other(String)
    }
}

extension Stripe.TaxProductResourceCustomerDetails {
    public enum TaxabilityOverride: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customerExempt
        case none
        case reverseCharge
        case other(String)
    }
}
