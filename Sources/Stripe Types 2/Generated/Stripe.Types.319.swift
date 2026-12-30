public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceChecks: Hashable, Sendable, JSON.Coded {
        public var addressLine1Check: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceChecks.AddressLine1Check?
        public var addressPostalCodeCheck: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceChecks.AddressPostalCodeCheck?
        public var cvcCheck: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceChecks.CvcCheck?

        public init(
            addressLine1Check: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceChecks.AddressLine1Check? = nil,
            addressPostalCodeCheck: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceChecks.AddressPostalCodeCheck? = nil,
            cvcCheck: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceChecks.CvcCheck? = nil
        ) {
            self.addressLine1Check = addressLine1Check
            self.addressPostalCodeCheck = addressPostalCodeCheck
            self.cvcCheck = cvcCheck
        }
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceChecks.AddressLine1Check {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fail": .fail
            case "pass": .pass
            case "unavailable": .unavailable
            case "unchecked": .unchecked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fail: "fail"
        case .pass: "pass"
        case .unavailable: "unavailable"
        case .unchecked: "unchecked"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceChecks.AddressPostalCodeCheck {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fail": .fail
            case "pass": .pass
            case "unavailable": .unavailable
            case "unchecked": .unchecked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fail: "fail"
        case .pass: "pass"
        case .unavailable: "unavailable"
        case .unchecked: "unchecked"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceChecks.CvcCheck {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fail": .fail
            case "pass": .pass
            case "unavailable": .unavailable
            case "unchecked": .unchecked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fail: "fail"
        case .pass: "pass"
        case .unavailable: "unavailable"
        case .unchecked: "unchecked"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceChecks {
    public enum AddressLine1Check: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fail
        case pass
        case unavailable
        case unchecked
        case other(String)
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceChecks {
    public enum AddressPostalCodeCheck: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fail
        case pass
        case unavailable
        case unchecked
        case other(String)
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceChecks {
    public enum CvcCheck: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fail
        case pass
        case unavailable
        case unchecked
        case other(String)
    }
}
