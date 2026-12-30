public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodUsBankAccountBlocked: Hashable, Sendable, JSON.Coded {
        public var networkCode: Stripe.PaymentMethodUsBankAccountBlocked.NetworkCode?
        public var reason: Stripe.PaymentMethodUsBankAccountBlocked.Reason?

        public init(networkCode: Stripe.PaymentMethodUsBankAccountBlocked.NetworkCode? = nil, reason: Stripe.PaymentMethodUsBankAccountBlocked.Reason? = nil) {
            self.networkCode = networkCode
            self.reason = reason
        }
    }
}

extension Stripe.PaymentMethodUsBankAccountBlocked.NetworkCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "R02": .r02
            case "R03": .r03
            case "R04": .r04
            case "R05": .r05
            case "R07": .r07
            case "R08": .r08
            case "R10": .r10
            case "R11": .r11
            case "R16": .r16
            case "R20": .r20
            case "R29": .r29
            case "R31": .r31
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .r02: "R02"
        case .r03: "R03"
        case .r04: "R04"
        case .r05: "R05"
        case .r07: "R07"
        case .r08: "R08"
        case .r10: "R10"
        case .r11: "R11"
        case .r16: "R16"
        case .r20: "R20"
        case .r29: "R29"
        case .r31: "R31"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodUsBankAccountBlocked.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bank_account_closed": .bankAccountClosed
            case "bank_account_frozen": .bankAccountFrozen
            case "bank_account_invalid_details": .bankAccountInvalidDetails
            case "bank_account_restricted": .bankAccountRestricted
            case "bank_account_unusable": .bankAccountUnusable
            case "debit_not_authorized": .debitNotAuthorized
            case "tokenized_account_number_deactivated": .tokenizedAccountNumberDeactivated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bankAccountClosed: "bank_account_closed"
        case .bankAccountFrozen: "bank_account_frozen"
        case .bankAccountInvalidDetails: "bank_account_invalid_details"
        case .bankAccountRestricted: "bank_account_restricted"
        case .bankAccountUnusable: "bank_account_unusable"
        case .debitNotAuthorized: "debit_not_authorized"
        case .tokenizedAccountNumberDeactivated: "tokenized_account_number_deactivated"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodUsBankAccountBlocked {
    public enum NetworkCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case r02
        case r03
        case r04
        case r05
        case r07
        case r08
        case r10
        case r11
        case r16
        case r20
        case r29
        case r31
        case other(String)
    }
}

extension Stripe.PaymentMethodUsBankAccountBlocked {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bankAccountClosed
        case bankAccountFrozen
        case bankAccountInvalidDetails
        case bankAccountRestricted
        case bankAccountUnusable
        case debitNotAuthorized
        case tokenizedAccountNumberDeactivated
        case other(String)
    }
}
