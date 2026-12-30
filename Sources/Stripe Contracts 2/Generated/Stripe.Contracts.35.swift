public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_4

extension StripeContracts2.V2.Signals {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccountSignals: AccountSignals.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts2.V2.Signals.AccountSignals.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts2.V2.Signals.AccountSignals.Reply.List
            func get(id: String) async throws(Stripe.Failure) -> Stripe.V2SignalsAccountSignal
        }
    }
}

extension StripeContracts2.V2.Signals.AccountSignals: HTTP.Interface {}

extension StripeContracts2.V2.Signals.AccountSignals.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/signals/account_signals"
        HTTP.Query.form(StripeContracts2.V2.Signals.AccountSignals.Request.ListQuery.self)
    }
}

extension StripeContracts2.V2.Signals.AccountSignals.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/signals/account_signals"
        \.id
    }
}

extension StripeContracts2.V2.Signals.AccountSignals {
    public enum Request {}
}

extension StripeContracts2.V2.Signals.AccountSignals.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var accountDetails: StripeContracts2.V2.Signals.AccountSignals.Request.ListQuery.AccountDetails
        public var type: [StripeContracts2.V2.Signals.AccountSignals.Request.ListQuery.TypeValue]
        public var created: StripeContracts2.V2.Signals.AccountSignals.Request.ListQuery.Created?
        public var latestPerType: Bool?
        public var limit: Int64?
        public var page: String?

        public init(
            accountDetails: StripeContracts2.V2.Signals.AccountSignals.Request.ListQuery.AccountDetails,
            type: [StripeContracts2.V2.Signals.AccountSignals.Request.ListQuery.TypeValue],
            created: StripeContracts2.V2.Signals.AccountSignals.Request.ListQuery.Created? = nil,
            latestPerType: Bool? = nil,
            limit: Int64? = nil,
            page: String? = nil
        ) {
            self.accountDetails = accountDetails
            self.type = type
            self.created = created
            self.latestPerType = latestPerType
            self.limit = limit
            self.page = page
        }
    }
}

extension StripeContracts2.V2.Signals.AccountSignals {
    public enum Reply {}
}

extension StripeContracts2.V2.Signals.AccountSignals.Reply {
    @Coded(keys: .snake)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.V2SignalsAccountSignal]
        public let object: StripeContracts2.V2.Signals.AccountSignals.Reply.List.Object
        public var nextPageUrl: String?
        public var previousPageUrl: String?

        public init(data: [Stripe.V2SignalsAccountSignal], nextPageUrl: String? = nil, previousPageUrl: String? = nil) {
            self.data = data
            self.nextPageUrl = nextPageUrl
            self.previousPageUrl = previousPageUrl
            self.object = .v2List
        }

        private init(data: [Stripe.V2SignalsAccountSignal], object: StripeContracts2.V2.Signals.AccountSignals.Reply.List.Object, nextPageUrl: String?, previousPageUrl: String?) {
            self.data = data
            self.object = object
            self.nextPageUrl = nextPageUrl
            self.previousPageUrl = previousPageUrl
        }
    }
}

extension StripeContracts2.V2.Signals.AccountSignals.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts2.V2.Signals.AccountSignals.Request.ListQuery {
    @Form(keys: .snake)
    public struct AccountDetails: Hashable, Sendable, Form.Coded {
        public var account: String?
        public var customer: String?

        public init(account: String? = nil, customer: String? = nil) {
            self.account = account
            self.customer = customer
        }
    }
}

extension StripeContracts2.V2.Signals.AccountSignals.Request.ListQuery {
    @Form(keys: .snake)
    public struct Created: Hashable, Sendable, Form.Coded {
        public var gt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var gte: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lte: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            gt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            gte: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lte: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
        }
    }
}

extension StripeContracts2.V2.Signals.AccountSignals.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fraudulentMerchant = "fraudulent_merchant"
        case fraudulentWebsite = "fraudulent_website"
        case userAccountSharing = "user_account_sharing"
        case userMultiAccounting = "user_multi_accounting"
    }
}

extension StripeContracts2.V2.Signals.AccountSignals.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts2.V2.Signals.AccountSignals.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2List = "v2.list"
    }
}
