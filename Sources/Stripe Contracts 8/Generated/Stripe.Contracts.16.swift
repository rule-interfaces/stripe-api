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
public import Stripe_Types_1
public import Stripe_Types_5

extension StripeContracts8.Terminal {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configurations: Configurations.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts8.Terminal.Configurations.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Configurations.Reply.List
            func create(
                _ headers: StripeContracts8.Terminal.Configurations.Request.CreateHeaders,
                _ request: StripeContracts8.Terminal.Configurations.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.TerminalConfiguration
            func get(configuration: String, _ query: StripeContracts8.Terminal.Configurations.Request.GetQuery) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Configurations.Reply.Get
            func update(
                configuration: String,
                _ headers: StripeContracts8.Terminal.Configurations.Request.UpdateHeaders,
                _ request: StripeContracts8.Terminal.Configurations.Request.Update
            ) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Configurations.Reply.Update
            func delete(configuration: String) async throws(Stripe.Failure) -> Stripe.DeletedTerminalConfiguration
        }
    }
}

extension StripeContracts8.Terminal.Configurations: HTTP.Interface {}

extension StripeContracts8.Terminal.Configurations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/terminal/configurations"
        HTTP.Query.form(StripeContracts8.Terminal.Configurations.Request.ListQuery.self)
    }
}

extension StripeContracts8.Terminal.Configurations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/terminal/configurations"
        HTTP.Header.record(StripeContracts8.Terminal.Configurations.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts8.Terminal.Configurations.Request.Create.self)
    }
}

extension StripeContracts8.Terminal.Configurations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/terminal/configurations"
        \.configuration
        HTTP.Query.form(StripeContracts8.Terminal.Configurations.Request.GetQuery.self)
    }
}

extension StripeContracts8.Terminal.Configurations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/terminal/configurations"
        \.configuration
        HTTP.Header.record(StripeContracts8.Terminal.Configurations.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts8.Terminal.Configurations.Request.Update.self)
    }
}

extension StripeContracts8.Terminal.Configurations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/terminal/configurations"
        \.configuration
    }
}

extension StripeContracts8.Terminal.Configurations {
    public enum Request {}
}

extension StripeContracts8.Terminal.Configurations.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var endingBefore: String?
        public var expand: [String]?
        public var isAccountDefault: Bool?
        public var limit: Int64?
        public var startingAfter: String?

        public init(endingBefore: String? = nil, expand: [String]? = nil, isAccountDefault: Bool? = nil, limit: Int64? = nil, startingAfter: String? = nil) {
            self.endingBefore = endingBefore
            self.expand = expand
            self.isAccountDefault = isAccountDefault
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var bbposWisepad3: StripeContracts8.Terminal.Configurations.Request.Create.BbposWisepad3?
        public var bbposWiseposE: StripeContracts8.Terminal.Configurations.Request.Create.BbposWiseposE?
        public var cellular: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Create.Cellular>?
        public var expand: [String]?
        public var name: String?
        public var offline: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Create.Offline>?
        public var readerSecurity: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Create.ReaderSecurity>?
        public var rebootWindow: StripeContracts8.Terminal.Configurations.Request.Create.RebootWindow?
        public var stripeS700: StripeContracts8.Terminal.Configurations.Request.Create.StripeS700?
        public var stripeS710: StripeContracts8.Terminal.Configurations.Request.Create.StripeS710?
        public var stripeT600: StripeContracts8.Terminal.Configurations.Request.Create.StripeT600?
        public var tipping: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Create.Tipping>?
        public var verifoneM425: StripeContracts8.Terminal.Configurations.Request.Create.VerifoneM425?
        public var verifoneP400: StripeContracts8.Terminal.Configurations.Request.Create.VerifoneP400?
        public var verifoneP630: StripeContracts8.Terminal.Configurations.Request.Create.VerifoneP630?
        public var verifoneUx700: StripeContracts8.Terminal.Configurations.Request.Create.VerifoneUx700?
        public var verifoneV660p: StripeContracts8.Terminal.Configurations.Request.Create.VerifoneV660p?
        public var wifi: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Create.Wifi>?

        @inline(never)
        public init(
            bbposWisepad3: StripeContracts8.Terminal.Configurations.Request.Create.BbposWisepad3? = nil,
            bbposWiseposE: StripeContracts8.Terminal.Configurations.Request.Create.BbposWiseposE? = nil,
            cellular: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Create.Cellular>? = nil,
            expand: [String]? = nil,
            name: String? = nil,
            offline: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Create.Offline>? = nil,
            readerSecurity: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Create.ReaderSecurity>? = nil,
            rebootWindow: StripeContracts8.Terminal.Configurations.Request.Create.RebootWindow? = nil,
            stripeS700: StripeContracts8.Terminal.Configurations.Request.Create.StripeS700? = nil,
            stripeS710: StripeContracts8.Terminal.Configurations.Request.Create.StripeS710? = nil,
            stripeT600: StripeContracts8.Terminal.Configurations.Request.Create.StripeT600? = nil,
            tipping: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Create.Tipping>? = nil,
            verifoneM425: StripeContracts8.Terminal.Configurations.Request.Create.VerifoneM425? = nil,
            verifoneP400: StripeContracts8.Terminal.Configurations.Request.Create.VerifoneP400? = nil,
            verifoneP630: StripeContracts8.Terminal.Configurations.Request.Create.VerifoneP630? = nil,
            verifoneUx700: StripeContracts8.Terminal.Configurations.Request.Create.VerifoneUx700? = nil,
            verifoneV660p: StripeContracts8.Terminal.Configurations.Request.Create.VerifoneV660p? = nil,
            wifi: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Create.Wifi>? = nil
        ) {
            self.bbposWisepad3 = bbposWisepad3
            self.bbposWiseposE = bbposWiseposE
            self.cellular = cellular
            self.expand = expand
            self.name = name
            self.offline = offline
            self.readerSecurity = readerSecurity
            self.rebootWindow = rebootWindow
            self.stripeS700 = stripeS700
            self.stripeS710 = stripeS710
            self.stripeT600 = stripeT600
            self.tipping = tipping
            self.verifoneM425 = verifoneM425
            self.verifoneP400 = verifoneP400
            self.verifoneP630 = verifoneP630
            self.verifoneUx700 = verifoneUx700
            self.verifoneV660p = verifoneV660p
            self.wifi = wifi
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var bbposWisepad3: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.BbposWisepad3>?
        public var bbposWiseposE: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.BbposWiseposE>?
        public var cellular: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.Cellular>?
        public var expand: [String]?
        public var name: String?
        public var offline: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.Offline>?
        public var readerSecurity: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.ReaderSecurity>?
        public var rebootWindow: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.RebootWindow>?
        public var stripeS700: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.StripeS700>?
        public var stripeS710: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.StripeS710>?
        public var stripeT600: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.StripeT600>?
        public var tipping: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.Tipping>?
        public var verifoneM425: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.VerifoneM425>?
        public var verifoneP400: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.VerifoneP400>?
        public var verifoneP630: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.VerifoneP630>?
        public var verifoneUx700: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.VerifoneUx700>?
        public var verifoneV660p: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.VerifoneV660p>?
        public var wifi: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.Wifi>?

        @inline(never)
        public init(
            bbposWisepad3: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.BbposWisepad3>? = nil,
            bbposWiseposE: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.BbposWiseposE>? = nil,
            cellular: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.Cellular>? = nil,
            expand: [String]? = nil,
            name: String? = nil,
            offline: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.Offline>? = nil,
            readerSecurity: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.ReaderSecurity>? = nil,
            rebootWindow: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.RebootWindow>? = nil,
            stripeS700: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.StripeS700>? = nil,
            stripeS710: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.StripeS710>? = nil,
            stripeT600: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.StripeT600>? = nil,
            tipping: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.Tipping>? = nil,
            verifoneM425: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.VerifoneM425>? = nil,
            verifoneP400: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.VerifoneP400>? = nil,
            verifoneP630: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.VerifoneP630>? = nil,
            verifoneUx700: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.VerifoneUx700>? = nil,
            verifoneV660p: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.VerifoneV660p>? = nil,
            wifi: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.Wifi>? = nil
        ) {
            self.bbposWisepad3 = bbposWisepad3
            self.bbposWiseposE = bbposWiseposE
            self.cellular = cellular
            self.expand = expand
            self.name = name
            self.offline = offline
            self.readerSecurity = readerSecurity
            self.rebootWindow = rebootWindow
            self.stripeS700 = stripeS700
            self.stripeS710 = stripeS710
            self.stripeT600 = stripeT600
            self.tipping = tipping
            self.verifoneM425 = verifoneM425
            self.verifoneP400 = verifoneP400
            self.verifoneP630 = verifoneP630
            self.verifoneUx700 = verifoneUx700
            self.verifoneV660p = verifoneV660p
            self.wifi = wifi
        }
    }
}

extension StripeContracts8.Terminal.Configurations {
    public enum Reply {}
}

extension StripeContracts8.Terminal.Configurations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.TerminalConfiguration]
        public var hasMore: Bool
        public let object: StripeContracts8.Terminal.Configurations.Reply.List.Object
        public var url: String

        public init(data: [Stripe.TerminalConfiguration], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.TerminalConfiguration], hasMore: Bool, object: StripeContracts8.Terminal.Configurations.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case terminalConfiguration(Stripe.TerminalConfiguration)
        indirect case deletedTerminalConfiguration(Stripe.DeletedTerminalConfiguration)
        case other(JSON)
    }
}

extension StripeContracts8.Terminal.Configurations.Reply {
    public enum Update: Hashable, Sendable, JSON.Coded {
        indirect case terminalConfiguration(Stripe.TerminalConfiguration)
        indirect case deletedTerminalConfiguration(Stripe.DeletedTerminalConfiguration)
        case other(JSON)
    }
}

extension StripeContracts8.Terminal.Configurations.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts8.Terminal.Configurations.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts8.Terminal.Configurations.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Terminal.Configurations.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create.Tipping {
    @Form(keys: .snake)
    public struct Aed: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create.Tipping {
    @Form(keys: .snake)
    public struct Aud: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create.Tipping {
    @Form(keys: .snake)
    public struct Cad: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create.Tipping {
    @Form(keys: .snake)
    public struct Chf: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create.Tipping {
    @Form(keys: .snake)
    public struct Czk: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create.Tipping {
    @Form(keys: .snake)
    public struct Dkk: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create.Tipping {
    @Form(keys: .snake)
    public struct Eur: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create.Tipping {
    @Form(keys: .snake)
    public struct Gbp: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create.Tipping {
    @Form(keys: .snake)
    public struct Gip: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create.Tipping {
    @Form(keys: .snake)
    public struct Hkd: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create.Tipping {
    @Form(keys: .snake)
    public struct Huf: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create.Tipping {
    @Form(keys: .snake)
    public struct Jpy: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create.Tipping {
    @Form(keys: .snake)
    public struct Mxn: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create.Tipping {
    @Form(keys: .snake)
    public struct Myr: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create.Tipping {
    @Form(keys: .snake)
    public struct Nok: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create.Tipping {
    @Form(keys: .snake)
    public struct Nzd: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create.Tipping {
    @Form(keys: .snake)
    public struct Pln: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create.Tipping {
    @Form(keys: .snake)
    public struct Ron: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create.Tipping {
    @Form(keys: .snake)
    public struct Sek: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create.Tipping {
    @Form(keys: .snake)
    public struct Sgd: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create.Tipping {
    @Form(keys: .snake)
    public struct Usd: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create.Wifi.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Terminal.Configurations.Request.Create.Wifi {
    @Form(keys: .snake)
    public struct EnterpriseEapPeap: Hashable, Sendable, Form.Coded {
        public var password: String
        public var ssid: String
        public var username: String
        public var caCertificateFile: String?

        public init(password: String, ssid: String, username: String, caCertificateFile: String? = nil) {
            self.password = password
            self.ssid = ssid
            self.username = username
            self.caCertificateFile = caCertificateFile
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create.Wifi {
    @Form(keys: .snake)
    public struct EnterpriseEapTls: Hashable, Sendable, Form.Coded {
        public var clientCertificateFile: String
        public var privateKeyFile: String
        public var ssid: String
        public var caCertificateFile: String?
        public var privateKeyFilePassword: String?

        public init(clientCertificateFile: String, privateKeyFile: String, ssid: String, caCertificateFile: String? = nil, privateKeyFilePassword: String? = nil) {
            self.clientCertificateFile = clientCertificateFile
            self.privateKeyFile = privateKeyFile
            self.ssid = ssid
            self.caCertificateFile = caCertificateFile
            self.privateKeyFilePassword = privateKeyFilePassword
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create.Wifi {
    @Form(keys: .snake)
    public struct PersonalPsk: Hashable, Sendable, Form.Coded {
        public var password: String
        public var ssid: String

        public init(password: String, ssid: String) {
            self.password = password
            self.ssid = ssid
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create.Wifi {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case enterpriseEapPeap = "enterprise_eap_peap"
        case enterpriseEapTls = "enterprise_eap_tls"
        case personalPsk = "personal_psk"
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create {
    @Form(keys: .snake)
    public struct BbposWisepad3: Hashable, Sendable, Form.Coded {
        public var splashscreen: Stripe.Change<String>?

        public init(splashscreen: Stripe.Change<String>? = nil) {
            self.splashscreen = splashscreen
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create {
    @Form(keys: .snake)
    public struct BbposWiseposE: Hashable, Sendable, Form.Coded {
        public var splashscreen: Stripe.Change<String>?

        public init(splashscreen: Stripe.Change<String>? = nil) {
            self.splashscreen = splashscreen
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create {
    @Form(keys: .snake)
    public struct Cellular: Hashable, Sendable, Form.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create {
    @Form(keys: .snake)
    public struct Offline: Hashable, Sendable, Form.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create {
    @Form(keys: .snake)
    public struct ReaderSecurity: Hashable, Sendable, Form.Coded {
        public var adminMenuPasscode: Stripe.Change<String>?

        public init(adminMenuPasscode: Stripe.Change<String>? = nil) {
            self.adminMenuPasscode = adminMenuPasscode
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create {
    @Form(keys: .snake)
    public struct RebootWindow: Hashable, Sendable, Form.Coded {
        public var endHour: Int64
        public var startHour: Int64

        public init(endHour: Int64, startHour: Int64) {
            self.endHour = endHour
            self.startHour = startHour
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create {
    @Form(keys: .snake)
    public struct StripeS700: Hashable, Sendable, Form.Coded {
        public var splashscreen: Stripe.Change<String>?

        public init(splashscreen: Stripe.Change<String>? = nil) {
            self.splashscreen = splashscreen
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create {
    @Form(keys: .snake)
    public struct StripeS710: Hashable, Sendable, Form.Coded {
        public var splashscreen: Stripe.Change<String>?

        public init(splashscreen: Stripe.Change<String>? = nil) {
            self.splashscreen = splashscreen
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create {
    @Form(keys: .snake)
    public struct StripeT600: Hashable, Sendable, Form.Coded {
        public var splashscreen: Stripe.Change<String>?

        public init(splashscreen: Stripe.Change<String>? = nil) {
            self.splashscreen = splashscreen
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create {
    @Form(keys: .snake)
    public struct Tipping: Hashable, Sendable, Form.Coded {
        public var aed: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Aed?
        public var aud: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Aud?
        public var cad: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Cad?
        public var chf: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Chf?
        public var czk: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Czk?
        public var dkk: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Dkk?
        public var eur: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Eur?
        public var gbp: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Gbp?
        public var gip: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Gip?
        public var hkd: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Hkd?
        public var huf: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Huf?
        public var jpy: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Jpy?
        public var mxn: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Mxn?
        public var myr: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Myr?
        public var nok: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Nok?
        public var nzd: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Nzd?
        public var pln: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Pln?
        public var ron: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Ron?
        public var sek: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Sek?
        public var sgd: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Sgd?
        public var usd: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Usd?

        public init(
            aed: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Aed? = nil,
            aud: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Aud? = nil,
            cad: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Cad? = nil,
            chf: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Chf? = nil,
            czk: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Czk? = nil,
            dkk: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Dkk? = nil,
            eur: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Eur? = nil,
            gbp: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Gbp? = nil,
            gip: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Gip? = nil,
            hkd: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Hkd? = nil,
            huf: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Huf? = nil,
            jpy: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Jpy? = nil,
            mxn: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Mxn? = nil,
            myr: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Myr? = nil,
            nok: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Nok? = nil,
            nzd: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Nzd? = nil,
            pln: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Pln? = nil,
            ron: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Ron? = nil,
            sek: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Sek? = nil,
            sgd: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Sgd? = nil,
            usd: StripeContracts8.Terminal.Configurations.Request.Create.Tipping.Usd? = nil
        ) {
            self.aed = aed
            self.aud = aud
            self.cad = cad
            self.chf = chf
            self.czk = czk
            self.dkk = dkk
            self.eur = eur
            self.gbp = gbp
            self.gip = gip
            self.hkd = hkd
            self.huf = huf
            self.jpy = jpy
            self.mxn = mxn
            self.myr = myr
            self.nok = nok
            self.nzd = nzd
            self.pln = pln
            self.ron = ron
            self.sek = sek
            self.sgd = sgd
            self.usd = usd
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create {
    @Form(keys: .snake)
    public struct VerifoneM425: Hashable, Sendable, Form.Coded {
        public var splashscreen: Stripe.Change<String>?

        public init(splashscreen: Stripe.Change<String>? = nil) {
            self.splashscreen = splashscreen
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create {
    @Form(keys: .snake)
    public struct VerifoneP400: Hashable, Sendable, Form.Coded {
        public var splashscreen: Stripe.Change<String>?

        public init(splashscreen: Stripe.Change<String>? = nil) {
            self.splashscreen = splashscreen
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create {
    @Form(keys: .snake)
    public struct VerifoneP630: Hashable, Sendable, Form.Coded {
        public var splashscreen: Stripe.Change<String>?

        public init(splashscreen: Stripe.Change<String>? = nil) {
            self.splashscreen = splashscreen
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create {
    @Form(keys: .snake)
    public struct VerifoneUx700: Hashable, Sendable, Form.Coded {
        public var splashscreen: Stripe.Change<String>?

        public init(splashscreen: Stripe.Change<String>? = nil) {
            self.splashscreen = splashscreen
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create {
    @Form(keys: .snake)
    public struct VerifoneV660p: Hashable, Sendable, Form.Coded {
        public var splashscreen: Stripe.Change<String>?

        public init(splashscreen: Stripe.Change<String>? = nil) {
            self.splashscreen = splashscreen
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Create {
    @Form(keys: .snake)
    public struct Wifi: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Terminal.Configurations.Request.Create.Wifi.TypeValue
        public var enterpriseEapPeap: StripeContracts8.Terminal.Configurations.Request.Create.Wifi.EnterpriseEapPeap?
        public var enterpriseEapTls: StripeContracts8.Terminal.Configurations.Request.Create.Wifi.EnterpriseEapTls?
        public var personalPsk: StripeContracts8.Terminal.Configurations.Request.Create.Wifi.PersonalPsk?

        public init(
            type: StripeContracts8.Terminal.Configurations.Request.Create.Wifi.TypeValue,
            enterpriseEapPeap: StripeContracts8.Terminal.Configurations.Request.Create.Wifi.EnterpriseEapPeap? = nil,
            enterpriseEapTls: StripeContracts8.Terminal.Configurations.Request.Create.Wifi.EnterpriseEapTls? = nil,
            personalPsk: StripeContracts8.Terminal.Configurations.Request.Create.Wifi.PersonalPsk? = nil
        ) {
            self.type = type
            self.enterpriseEapPeap = enterpriseEapPeap
            self.enterpriseEapTls = enterpriseEapTls
            self.personalPsk = personalPsk
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Reply.Get {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("terminal.configuration") {
                    return .deletedTerminalConfiguration(try Stripe.DeletedTerminalConfiguration.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("terminal.configuration") { return .terminalConfiguration(try Stripe.TerminalConfiguration.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .terminalConfiguration(let value): try Stripe.TerminalConfiguration.coder.json(value)
                case .deletedTerminalConfiguration(let value): try Stripe.DeletedTerminalConfiguration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension StripeContracts8.Terminal.Configurations.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Terminal.Configurations.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update.Tipping {
    @Form(keys: .snake)
    public struct Aed: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update.Tipping {
    @Form(keys: .snake)
    public struct Aud: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update.Tipping {
    @Form(keys: .snake)
    public struct Cad: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update.Tipping {
    @Form(keys: .snake)
    public struct Chf: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update.Tipping {
    @Form(keys: .snake)
    public struct Czk: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update.Tipping {
    @Form(keys: .snake)
    public struct Dkk: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update.Tipping {
    @Form(keys: .snake)
    public struct Eur: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update.Tipping {
    @Form(keys: .snake)
    public struct Gbp: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update.Tipping {
    @Form(keys: .snake)
    public struct Gip: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update.Tipping {
    @Form(keys: .snake)
    public struct Hkd: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update.Tipping {
    @Form(keys: .snake)
    public struct Huf: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update.Tipping {
    @Form(keys: .snake)
    public struct Jpy: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update.Tipping {
    @Form(keys: .snake)
    public struct Mxn: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update.Tipping {
    @Form(keys: .snake)
    public struct Myr: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update.Tipping {
    @Form(keys: .snake)
    public struct Nok: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update.Tipping {
    @Form(keys: .snake)
    public struct Nzd: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update.Tipping {
    @Form(keys: .snake)
    public struct Pln: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update.Tipping {
    @Form(keys: .snake)
    public struct Ron: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update.Tipping {
    @Form(keys: .snake)
    public struct Sek: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update.Tipping {
    @Form(keys: .snake)
    public struct Sgd: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update.Tipping {
    @Form(keys: .snake)
    public struct Usd: Hashable, Sendable, Form.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update.Wifi.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Terminal.Configurations.Request.Update.Wifi {
    @Form(keys: .snake)
    public struct EnterpriseEapPeap: Hashable, Sendable, Form.Coded {
        public var password: String
        public var ssid: String
        public var username: String
        public var caCertificateFile: String?

        public init(password: String, ssid: String, username: String, caCertificateFile: String? = nil) {
            self.password = password
            self.ssid = ssid
            self.username = username
            self.caCertificateFile = caCertificateFile
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update.Wifi {
    @Form(keys: .snake)
    public struct EnterpriseEapTls: Hashable, Sendable, Form.Coded {
        public var clientCertificateFile: String
        public var privateKeyFile: String
        public var ssid: String
        public var caCertificateFile: String?
        public var privateKeyFilePassword: String?

        public init(clientCertificateFile: String, privateKeyFile: String, ssid: String, caCertificateFile: String? = nil, privateKeyFilePassword: String? = nil) {
            self.clientCertificateFile = clientCertificateFile
            self.privateKeyFile = privateKeyFile
            self.ssid = ssid
            self.caCertificateFile = caCertificateFile
            self.privateKeyFilePassword = privateKeyFilePassword
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update.Wifi {
    @Form(keys: .snake)
    public struct PersonalPsk: Hashable, Sendable, Form.Coded {
        public var password: String
        public var ssid: String

        public init(password: String, ssid: String) {
            self.password = password
            self.ssid = ssid
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update.Wifi {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case enterpriseEapPeap = "enterprise_eap_peap"
        case enterpriseEapTls = "enterprise_eap_tls"
        case personalPsk = "personal_psk"
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update {
    @Form(keys: .snake)
    public struct BbposWisepad3: Hashable, Sendable, Form.Coded {
        public var splashscreen: Stripe.Change<String>?

        public init(splashscreen: Stripe.Change<String>? = nil) {
            self.splashscreen = splashscreen
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update {
    @Form(keys: .snake)
    public struct BbposWiseposE: Hashable, Sendable, Form.Coded {
        public var splashscreen: Stripe.Change<String>?

        public init(splashscreen: Stripe.Change<String>? = nil) {
            self.splashscreen = splashscreen
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update {
    @Form(keys: .snake)
    public struct Cellular: Hashable, Sendable, Form.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update {
    @Form(keys: .snake)
    public struct Offline: Hashable, Sendable, Form.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update {
    @Form(keys: .snake)
    public struct ReaderSecurity: Hashable, Sendable, Form.Coded {
        public var adminMenuPasscode: Stripe.Change<String>?

        public init(adminMenuPasscode: Stripe.Change<String>? = nil) {
            self.adminMenuPasscode = adminMenuPasscode
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update {
    @Form(keys: .snake)
    public struct RebootWindow: Hashable, Sendable, Form.Coded {
        public var endHour: Int64
        public var startHour: Int64

        public init(endHour: Int64, startHour: Int64) {
            self.endHour = endHour
            self.startHour = startHour
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update {
    @Form(keys: .snake)
    public struct StripeS700: Hashable, Sendable, Form.Coded {
        public var splashscreen: Stripe.Change<String>?

        public init(splashscreen: Stripe.Change<String>? = nil) {
            self.splashscreen = splashscreen
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update {
    @Form(keys: .snake)
    public struct StripeS710: Hashable, Sendable, Form.Coded {
        public var splashscreen: Stripe.Change<String>?

        public init(splashscreen: Stripe.Change<String>? = nil) {
            self.splashscreen = splashscreen
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update {
    @Form(keys: .snake)
    public struct StripeT600: Hashable, Sendable, Form.Coded {
        public var splashscreen: Stripe.Change<String>?

        public init(splashscreen: Stripe.Change<String>? = nil) {
            self.splashscreen = splashscreen
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update {
    @Form(keys: .snake)
    public struct Tipping: Hashable, Sendable, Form.Coded {
        public var aed: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Aed?
        public var aud: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Aud?
        public var cad: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Cad?
        public var chf: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Chf?
        public var czk: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Czk?
        public var dkk: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Dkk?
        public var eur: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Eur?
        public var gbp: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Gbp?
        public var gip: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Gip?
        public var hkd: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Hkd?
        public var huf: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Huf?
        public var jpy: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Jpy?
        public var mxn: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Mxn?
        public var myr: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Myr?
        public var nok: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Nok?
        public var nzd: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Nzd?
        public var pln: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Pln?
        public var ron: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Ron?
        public var sek: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Sek?
        public var sgd: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Sgd?
        public var usd: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Usd?

        public init(
            aed: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Aed? = nil,
            aud: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Aud? = nil,
            cad: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Cad? = nil,
            chf: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Chf? = nil,
            czk: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Czk? = nil,
            dkk: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Dkk? = nil,
            eur: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Eur? = nil,
            gbp: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Gbp? = nil,
            gip: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Gip? = nil,
            hkd: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Hkd? = nil,
            huf: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Huf? = nil,
            jpy: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Jpy? = nil,
            mxn: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Mxn? = nil,
            myr: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Myr? = nil,
            nok: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Nok? = nil,
            nzd: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Nzd? = nil,
            pln: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Pln? = nil,
            ron: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Ron? = nil,
            sek: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Sek? = nil,
            sgd: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Sgd? = nil,
            usd: StripeContracts8.Terminal.Configurations.Request.Update.Tipping.Usd? = nil
        ) {
            self.aed = aed
            self.aud = aud
            self.cad = cad
            self.chf = chf
            self.czk = czk
            self.dkk = dkk
            self.eur = eur
            self.gbp = gbp
            self.gip = gip
            self.hkd = hkd
            self.huf = huf
            self.jpy = jpy
            self.mxn = mxn
            self.myr = myr
            self.nok = nok
            self.nzd = nzd
            self.pln = pln
            self.ron = ron
            self.sek = sek
            self.sgd = sgd
            self.usd = usd
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update {
    @Form(keys: .snake)
    public struct VerifoneM425: Hashable, Sendable, Form.Coded {
        public var splashscreen: Stripe.Change<String>?

        public init(splashscreen: Stripe.Change<String>? = nil) {
            self.splashscreen = splashscreen
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update {
    @Form(keys: .snake)
    public struct VerifoneP400: Hashable, Sendable, Form.Coded {
        public var splashscreen: Stripe.Change<String>?

        public init(splashscreen: Stripe.Change<String>? = nil) {
            self.splashscreen = splashscreen
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update {
    @Form(keys: .snake)
    public struct VerifoneP630: Hashable, Sendable, Form.Coded {
        public var splashscreen: Stripe.Change<String>?

        public init(splashscreen: Stripe.Change<String>? = nil) {
            self.splashscreen = splashscreen
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update {
    @Form(keys: .snake)
    public struct VerifoneUx700: Hashable, Sendable, Form.Coded {
        public var splashscreen: Stripe.Change<String>?

        public init(splashscreen: Stripe.Change<String>? = nil) {
            self.splashscreen = splashscreen
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update {
    @Form(keys: .snake)
    public struct VerifoneV660p: Hashable, Sendable, Form.Coded {
        public var splashscreen: Stripe.Change<String>?

        public init(splashscreen: Stripe.Change<String>? = nil) {
            self.splashscreen = splashscreen
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Request.Update {
    @Form(keys: .snake)
    public struct Wifi: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Terminal.Configurations.Request.Update.Wifi.TypeValue
        public var enterpriseEapPeap: StripeContracts8.Terminal.Configurations.Request.Update.Wifi.EnterpriseEapPeap?
        public var enterpriseEapTls: StripeContracts8.Terminal.Configurations.Request.Update.Wifi.EnterpriseEapTls?
        public var personalPsk: StripeContracts8.Terminal.Configurations.Request.Update.Wifi.PersonalPsk?

        public init(
            type: StripeContracts8.Terminal.Configurations.Request.Update.Wifi.TypeValue,
            enterpriseEapPeap: StripeContracts8.Terminal.Configurations.Request.Update.Wifi.EnterpriseEapPeap? = nil,
            enterpriseEapTls: StripeContracts8.Terminal.Configurations.Request.Update.Wifi.EnterpriseEapTls? = nil,
            personalPsk: StripeContracts8.Terminal.Configurations.Request.Update.Wifi.PersonalPsk? = nil
        ) {
            self.type = type
            self.enterpriseEapPeap = enterpriseEapPeap
            self.enterpriseEapTls = enterpriseEapTls
            self.personalPsk = personalPsk
        }
    }
}

extension StripeContracts8.Terminal.Configurations.Reply.Update {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("terminal.configuration") {
                    return .deletedTerminalConfiguration(try Stripe.DeletedTerminalConfiguration.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("terminal.configuration") { return .terminalConfiguration(try Stripe.TerminalConfiguration.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .terminalConfiguration(let value): try Stripe.TerminalConfiguration.coder.json(value)
                case .deletedTerminalConfiguration(let value): try Stripe.DeletedTerminalConfiguration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
