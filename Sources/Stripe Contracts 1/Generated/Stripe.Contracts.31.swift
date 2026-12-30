import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_4

extension StripeContracts1.V2.MoneyManagement.TestHelpers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FinancialAddresses: FinancialAddresses.Interface, Sendable {
        public protocol Interface {
            func credit(
                id: String,
                _ headers: StripeContracts1.V2.MoneyManagement.TestHelpers.FinancialAddresses.Request.CreditHeaders,
                _ request: StripeContracts1.V2.MoneyManagement.TestHelpers.FinancialAddresses.Request.Credit
            ) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementFinancialAddressCreditSimulation
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.TestHelpers.FinancialAddresses: HTTP.Interface {}

extension StripeContracts1.V2.MoneyManagement.TestHelpers.FinancialAddresses.Credit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/money_management/test_helpers/financial_addresses"
        \.id
        "credit"
        HTTP.Header.record(StripeContracts1.V2.MoneyManagement.TestHelpers.FinancialAddresses.Request.CreditHeaders.self)
        HTTP.Body.json(StripeContracts1.V2.MoneyManagement.TestHelpers.FinancialAddresses.Request.Credit.self)
    }
}

extension StripeContracts1.V2.MoneyManagement.TestHelpers.FinancialAddresses {
    public enum Request {}
}

extension StripeContracts1.V2.MoneyManagement.TestHelpers.FinancialAddresses.Request {
    public struct CreditHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.TestHelpers.FinancialAddresses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Credit: Hashable, Sendable, JSON.Coded {
        public var amount: StripeContracts1.V2.MoneyManagement.TestHelpers.FinancialAddresses.Request.Credit.Amount
        public var network: StripeContracts1.V2.MoneyManagement.TestHelpers.FinancialAddresses.Request.Credit.Network
        public var statementDescriptor: String?

        public init(
            amount: StripeContracts1.V2.MoneyManagement.TestHelpers.FinancialAddresses.Request.Credit.Amount,
            network: StripeContracts1.V2.MoneyManagement.TestHelpers.FinancialAddresses.Request.Credit.Network,
            statementDescriptor: String? = nil
        ) {
            self.amount = amount
            self.network = network
            self.statementDescriptor = statementDescriptor
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.TestHelpers.FinancialAddresses.Request.CreditHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.MoneyManagement.TestHelpers.FinancialAddresses.Request.CreditHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.TestHelpers.FinancialAddresses.Request.Credit.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ach": .ach
            case "chaps": .chaps
            case "fedwire": .fedwire
            case "fps": .fps
            case "rtp": .rtp
            case "sepa": .sepa
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ach: "ach"
        case .chaps: "chaps"
        case .fedwire: "fedwire"
        case .fps: "fps"
        case .rtp: "rtp"
        case .sepa: "sepa"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.TestHelpers.FinancialAddresses.Request.Credit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Amount: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var value: Int64

        public init(currency: String, value: Int64) {
            self.currency = currency
            self.value = value
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.TestHelpers.FinancialAddresses.Request.Credit {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ach
        case chaps
        case fedwire
        case fps
        case rtp
        case sepa
        case other(String)
    }
}
