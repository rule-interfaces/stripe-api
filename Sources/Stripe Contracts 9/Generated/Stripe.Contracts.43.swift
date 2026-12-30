public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stripe_Types

extension StripeContracts9.Treasury {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ReceivedCredits: ReceivedCredits.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts9.Treasury.ReceivedCredits.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts9.Treasury.ReceivedCredits.Reply.List
            func get(id: String, _ query: StripeContracts9.Treasury.ReceivedCredits.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.TreasuryReceivedCredit
        }
    }
}

extension StripeContracts9.Treasury.ReceivedCredits: HTTP.Interface {}

extension StripeContracts9.Treasury.ReceivedCredits.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/treasury/received_credits"
        HTTP.Query.form(StripeContracts9.Treasury.ReceivedCredits.Request.ListQuery.self)
    }
}

extension StripeContracts9.Treasury.ReceivedCredits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/treasury/received_credits"
        \.id
        HTTP.Query.form(StripeContracts9.Treasury.ReceivedCredits.Request.GetQuery.self)
    }
}

extension StripeContracts9.Treasury.ReceivedCredits {
    public enum Request {}
}

extension StripeContracts9.Treasury.ReceivedCredits.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var financialAccount: String
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var linkedFlows: StripeContracts9.Treasury.ReceivedCredits.Request.ListQuery.LinkedFlows?
        public var startingAfter: String?
        public var status: StripeContracts9.Treasury.ReceivedCredits.Request.ListQuery.Status?

        public init(
            financialAccount: String,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            linkedFlows: StripeContracts9.Treasury.ReceivedCredits.Request.ListQuery.LinkedFlows? = nil,
            startingAfter: String? = nil,
            status: StripeContracts9.Treasury.ReceivedCredits.Request.ListQuery.Status? = nil
        ) {
            self.financialAccount = financialAccount
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.linkedFlows = linkedFlows
            self.startingAfter = startingAfter
            self.status = status
        }
    }
}

extension StripeContracts9.Treasury.ReceivedCredits.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts9.Treasury.ReceivedCredits {
    public enum Reply {}
}

extension StripeContracts9.Treasury.ReceivedCredits.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.TreasuryReceivedCredit]
        public var hasMore: Bool
        public let object: StripeContracts9.Treasury.ReceivedCredits.Reply.List.Object
        public var url: String

        public init(data: [Stripe.TreasuryReceivedCredit], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.TreasuryReceivedCredit], hasMore: Bool, object: StripeContracts9.Treasury.ReceivedCredits.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts9.Treasury.ReceivedCredits.Request.ListQuery.LinkedFlows.SourceFlowType {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.ReceivedCredits.Request.ListQuery.LinkedFlows {
    public enum SourceFlowType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case creditReversal = "credit_reversal"
        case other
        case outboundPayment = "outbound_payment"
        case outboundTransfer = "outbound_transfer"
        case payout
    }
}

extension StripeContracts9.Treasury.ReceivedCredits.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.ReceivedCredits.Request.ListQuery {
    @Form(keys: .snake)
    public struct LinkedFlows: Hashable, Sendable, Form.Coded {
        public var sourceFlowType: StripeContracts9.Treasury.ReceivedCredits.Request.ListQuery.LinkedFlows.SourceFlowType

        public init(sourceFlowType: StripeContracts9.Treasury.ReceivedCredits.Request.ListQuery.LinkedFlows.SourceFlowType) {
            self.sourceFlowType = sourceFlowType
        }
    }
}

extension StripeContracts9.Treasury.ReceivedCredits.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case failed
        case succeeded
    }
}

extension StripeContracts9.Treasury.ReceivedCredits.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.ReceivedCredits.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
