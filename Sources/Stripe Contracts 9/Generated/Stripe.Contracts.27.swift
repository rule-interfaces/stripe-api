public import Coder
import Coder_Macros
public import Form
import Form_ISO_4217
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import ISO_4217
public import Interface
import JSON
import JSON_ISO_4217
public import Stripe_Types

extension StripeContracts9.TestHelpers.Treasury {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ReceivedDebits: ReceivedDebits.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: StripeContracts9.TestHelpers.Treasury.ReceivedDebits.Request.CreateHeaders,
                _ request: StripeContracts9.TestHelpers.Treasury.ReceivedDebits.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.TreasuryReceivedDebit
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.ReceivedDebits: HTTP.Interface {}

extension StripeContracts9.TestHelpers.Treasury.ReceivedDebits.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/test_helpers/treasury/received_debits"
        HTTP.Header.record(StripeContracts9.TestHelpers.Treasury.ReceivedDebits.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts9.TestHelpers.Treasury.ReceivedDebits.Request.Create.self)
    }
}

extension StripeContracts9.TestHelpers.Treasury.ReceivedDebits {
    public enum Request {}
}

extension StripeContracts9.TestHelpers.Treasury.ReceivedDebits.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.ReceivedDebits.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var financialAccount: String
        public let network: StripeContracts9.TestHelpers.Treasury.ReceivedDebits.Request.Create.Network
        public var description: String?
        public var expand: [String]?
        public var initiatingPaymentMethodDetails: StripeContracts9.TestHelpers.Treasury.ReceivedDebits.Request.Create.InitiatingPaymentMethodDetails?

        public init(
            amount: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            financialAccount: String,
            description: String? = nil,
            expand: [String]? = nil,
            initiatingPaymentMethodDetails: StripeContracts9.TestHelpers.Treasury.ReceivedDebits.Request.Create.InitiatingPaymentMethodDetails? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.financialAccount = financialAccount
            self.description = description
            self.expand = expand
            self.initiatingPaymentMethodDetails = initiatingPaymentMethodDetails
            self.network = .ach
        }

        private init(
            amount: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            financialAccount: String,
            network: StripeContracts9.TestHelpers.Treasury.ReceivedDebits.Request.Create.Network,
            description: String?,
            expand: [String]?,
            initiatingPaymentMethodDetails: StripeContracts9.TestHelpers.Treasury.ReceivedDebits.Request.Create.InitiatingPaymentMethodDetails?
        ) {
            self.amount = amount
            self.currency = currency
            self.financialAccount = financialAccount
            self.network = network
            self.description = description
            self.expand = expand
            self.initiatingPaymentMethodDetails = initiatingPaymentMethodDetails
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.ReceivedDebits.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.TestHelpers.Treasury.ReceivedDebits.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.ReceivedDebits.Request.Create.InitiatingPaymentMethodDetails.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Treasury.ReceivedDebits.Request.Create.InitiatingPaymentMethodDetails {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case usBankAccount = "us_bank_account"
    }
}

extension StripeContracts9.TestHelpers.Treasury.ReceivedDebits.Request.Create.InitiatingPaymentMethodDetails {
    @Form(keys: .snake)
    public struct UsBankAccount: Hashable, Sendable, Form.Coded {
        public var accountHolderName: String?
        public var accountNumber: String?
        public var routingNumber: String?

        public init(accountHolderName: String? = nil, accountNumber: String? = nil, routingNumber: String? = nil) {
            self.accountHolderName = accountHolderName
            self.accountNumber = accountNumber
            self.routingNumber = routingNumber
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.ReceivedDebits.Request.Create.Network {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Treasury.ReceivedDebits.Request.Create {
    @Form(keys: .snake)
    public struct InitiatingPaymentMethodDetails: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts9.TestHelpers.Treasury.ReceivedDebits.Request.Create.InitiatingPaymentMethodDetails.TypeValue
        public var usBankAccount: StripeContracts9.TestHelpers.Treasury.ReceivedDebits.Request.Create.InitiatingPaymentMethodDetails.UsBankAccount?

        public init(usBankAccount: StripeContracts9.TestHelpers.Treasury.ReceivedDebits.Request.Create.InitiatingPaymentMethodDetails.UsBankAccount? = nil) {
            self.usBankAccount = usBankAccount
            self.type = .usBankAccount
        }

        private init(
            type: StripeContracts9.TestHelpers.Treasury.ReceivedDebits.Request.Create.InitiatingPaymentMethodDetails.TypeValue,
            usBankAccount: StripeContracts9.TestHelpers.Treasury.ReceivedDebits.Request.Create.InitiatingPaymentMethodDetails.UsBankAccount?
        ) {
            self.type = type
            self.usBankAccount = usBankAccount
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.ReceivedDebits.Request.Create {
    public enum Network: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ach
    }
}
