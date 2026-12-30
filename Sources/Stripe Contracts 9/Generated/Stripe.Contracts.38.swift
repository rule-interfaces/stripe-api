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
import JSON
public import Stripe_Types
public import Stripe_Types_6

extension StripeContracts9.Treasury.FinancialAccounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Features: Features.Interface, Sendable {
        public protocol Interface {
            func get(financialAccount: String, _ query: StripeContracts9.Treasury.FinancialAccounts.Features.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.TreasuryFinancialAccountFeatures
            func update(
                financialAccount: String,
                _ headers: StripeContracts9.Treasury.FinancialAccounts.Features.Request.UpdateHeaders,
                _ request: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.TreasuryFinancialAccountFeatures
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Features: HTTP.Interface {}

extension StripeContracts9.Treasury.FinancialAccounts.Features.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/treasury/financial_accounts"
        \.financialAccount
        "features"
        HTTP.Query.form(StripeContracts9.Treasury.FinancialAccounts.Features.Request.GetQuery.self)
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Features.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/treasury/financial_accounts"
        \.financialAccount
        "features"
        HTTP.Header.record(StripeContracts9.Treasury.FinancialAccounts.Features.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.self)
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Features {
    public enum Request {}
}

extension StripeContracts9.Treasury.FinancialAccounts.Features.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Features.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Features.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var cardIssuing: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.CardIssuing?
        public var depositInsurance: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.DepositInsurance?
        public var expand: [String]?
        public var financialAddresses: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.FinancialAddresses?
        public var inboundTransfers: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.InboundTransfers?
        public var intraStripeFlows: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.IntraStripeFlows?
        public var outboundPayments: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.OutboundPayments?
        public var outboundTransfers: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.OutboundTransfers?

        public init(
            cardIssuing: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.CardIssuing? = nil,
            depositInsurance: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.DepositInsurance? = nil,
            expand: [String]? = nil,
            financialAddresses: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.FinancialAddresses? = nil,
            inboundTransfers: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.InboundTransfers? = nil,
            intraStripeFlows: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.IntraStripeFlows? = nil,
            outboundPayments: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.OutboundPayments? = nil,
            outboundTransfers: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.OutboundTransfers? = nil
        ) {
            self.cardIssuing = cardIssuing
            self.depositInsurance = depositInsurance
            self.expand = expand
            self.financialAddresses = financialAddresses
            self.inboundTransfers = inboundTransfers
            self.intraStripeFlows = intraStripeFlows
            self.outboundPayments = outboundPayments
            self.outboundTransfers = outboundTransfers
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Features.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.Treasury.FinancialAccounts.Features.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.FinancialAddresses {
    @Form(keys: .snake)
    public struct Aba: Hashable, Sendable, Form.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.InboundTransfers {
    @Form(keys: .snake)
    public struct Ach: Hashable, Sendable, Form.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.OutboundPayments {
    @Form(keys: .snake)
    public struct Ach: Hashable, Sendable, Form.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.OutboundPayments {
    @Form(keys: .snake)
    public struct UsDomesticWire: Hashable, Sendable, Form.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.OutboundTransfers {
    @Form(keys: .snake)
    public struct Ach: Hashable, Sendable, Form.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.OutboundTransfers {
    @Form(keys: .snake)
    public struct UsDomesticWire: Hashable, Sendable, Form.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update {
    @Form(keys: .snake)
    public struct CardIssuing: Hashable, Sendable, Form.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update {
    @Form(keys: .snake)
    public struct DepositInsurance: Hashable, Sendable, Form.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update {
    @Form(keys: .snake)
    public struct FinancialAddresses: Hashable, Sendable, Form.Coded {
        public var aba: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.FinancialAddresses.Aba?

        public init(aba: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.FinancialAddresses.Aba? = nil) {
            self.aba = aba
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update {
    @Form(keys: .snake)
    public struct InboundTransfers: Hashable, Sendable, Form.Coded {
        public var ach: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.InboundTransfers.Ach?

        public init(ach: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.InboundTransfers.Ach? = nil) {
            self.ach = ach
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update {
    @Form(keys: .snake)
    public struct IntraStripeFlows: Hashable, Sendable, Form.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update {
    @Form(keys: .snake)
    public struct OutboundPayments: Hashable, Sendable, Form.Coded {
        public var ach: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.OutboundPayments.Ach?
        public var usDomesticWire: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.OutboundPayments.UsDomesticWire?

        public init(
            ach: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.OutboundPayments.Ach? = nil,
            usDomesticWire: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.OutboundPayments.UsDomesticWire? = nil
        ) {
            self.ach = ach
            self.usDomesticWire = usDomesticWire
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update {
    @Form(keys: .snake)
    public struct OutboundTransfers: Hashable, Sendable, Form.Coded {
        public var ach: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.OutboundTransfers.Ach?
        public var usDomesticWire: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.OutboundTransfers.UsDomesticWire?

        public init(
            ach: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.OutboundTransfers.Ach? = nil,
            usDomesticWire: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.OutboundTransfers.UsDomesticWire? = nil
        ) {
            self.ach = ach
            self.usDomesticWire = usDomesticWire
        }
    }
}
