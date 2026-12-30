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
    public struct Locations: Locations.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts8.Terminal.Locations.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Locations.Reply.List
            func create(
                _ headers: StripeContracts8.Terminal.Locations.Request.CreateHeaders,
                _ request: StripeContracts8.Terminal.Locations.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.TerminalLocation
            func get(location: String, _ query: StripeContracts8.Terminal.Locations.Request.GetQuery) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Locations.Reply.Get
            func update(
                location: String,
                _ headers: StripeContracts8.Terminal.Locations.Request.UpdateHeaders,
                _ request: StripeContracts8.Terminal.Locations.Request.Update
            ) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Locations.Reply.Update
            func delete(location: String) async throws(Stripe.Failure) -> Stripe.DeletedTerminalLocation
        }
    }
}

extension StripeContracts8.Terminal.Locations: HTTP.Interface {}

extension StripeContracts8.Terminal.Locations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/terminal/locations"
        HTTP.Query.form(StripeContracts8.Terminal.Locations.Request.ListQuery.self)
    }
}

extension StripeContracts8.Terminal.Locations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/terminal/locations"
        HTTP.Header.record(StripeContracts8.Terminal.Locations.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts8.Terminal.Locations.Request.Create.self)
    }
}

extension StripeContracts8.Terminal.Locations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/terminal/locations"
        \.location
        HTTP.Query.form(StripeContracts8.Terminal.Locations.Request.GetQuery.self)
    }
}

extension StripeContracts8.Terminal.Locations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/terminal/locations"
        \.location
        HTTP.Header.record(StripeContracts8.Terminal.Locations.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts8.Terminal.Locations.Request.Update.self)
    }
}

extension StripeContracts8.Terminal.Locations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/terminal/locations"
        \.location
    }
}

extension StripeContracts8.Terminal.Locations {
    public enum Request {}
}

extension StripeContracts8.Terminal.Locations.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var deviceDeployGroup: String?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?

        public init(deviceDeployGroup: String? = nil, endingBefore: String? = nil, expand: [String]? = nil, limit: Int64? = nil, startingAfter: String? = nil) {
            self.deviceDeployGroup = deviceDeployGroup
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts8.Terminal.Locations.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.Locations.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts8.Terminal.Locations.Request.Create.Address?
        public var addressKana: StripeContracts8.Terminal.Locations.Request.Create.AddressKana?
        public var addressKanji: StripeContracts8.Terminal.Locations.Request.Create.AddressKanji?
        public var configurationOverrides: String?
        public var displayName: String?
        public var displayNameKana: String?
        public var displayNameKanji: String?
        public var expand: [String]?
        public var metadata: Stripe.Change<[String: String]>?
        public var phone: String?

        public init(
            address: StripeContracts8.Terminal.Locations.Request.Create.Address? = nil,
            addressKana: StripeContracts8.Terminal.Locations.Request.Create.AddressKana? = nil,
            addressKanji: StripeContracts8.Terminal.Locations.Request.Create.AddressKanji? = nil,
            configurationOverrides: String? = nil,
            displayName: String? = nil,
            displayNameKana: String? = nil,
            displayNameKanji: String? = nil,
            expand: [String]? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            phone: String? = nil
        ) {
            self.address = address
            self.addressKana = addressKana
            self.addressKanji = addressKanji
            self.configurationOverrides = configurationOverrides
            self.displayName = displayName
            self.displayNameKana = displayNameKana
            self.displayNameKanji = displayNameKanji
            self.expand = expand
            self.metadata = metadata
            self.phone = phone
        }
    }
}

extension StripeContracts8.Terminal.Locations.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts8.Terminal.Locations.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.Locations.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts8.Terminal.Locations.Request.Update.Address?
        public var addressKana: StripeContracts8.Terminal.Locations.Request.Update.AddressKana?
        public var addressKanji: StripeContracts8.Terminal.Locations.Request.Update.AddressKanji?
        public var configurationOverrides: Stripe.Change<String>?
        public var deviceDeployGroups: Stripe.Change<[String]>?
        public var displayName: Stripe.Change<String>?
        public var displayNameKana: Stripe.Change<String>?
        public var displayNameKanji: Stripe.Change<String>?
        public var expand: [String]?
        public var metadata: Stripe.Change<[String: String]>?
        public var phone: Stripe.Change<String>?

        public init(
            address: StripeContracts8.Terminal.Locations.Request.Update.Address? = nil,
            addressKana: StripeContracts8.Terminal.Locations.Request.Update.AddressKana? = nil,
            addressKanji: StripeContracts8.Terminal.Locations.Request.Update.AddressKanji? = nil,
            configurationOverrides: Stripe.Change<String>? = nil,
            deviceDeployGroups: Stripe.Change<[String]>? = nil,
            displayName: Stripe.Change<String>? = nil,
            displayNameKana: Stripe.Change<String>? = nil,
            displayNameKanji: Stripe.Change<String>? = nil,
            expand: [String]? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            phone: Stripe.Change<String>? = nil
        ) {
            self.address = address
            self.addressKana = addressKana
            self.addressKanji = addressKanji
            self.configurationOverrides = configurationOverrides
            self.deviceDeployGroups = deviceDeployGroups
            self.displayName = displayName
            self.displayNameKana = displayNameKana
            self.displayNameKanji = displayNameKanji
            self.expand = expand
            self.metadata = metadata
            self.phone = phone
        }
    }
}

extension StripeContracts8.Terminal.Locations {
    public enum Reply {}
}

extension StripeContracts8.Terminal.Locations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.TerminalLocation]
        public var hasMore: Bool
        public let object: StripeContracts8.Terminal.Locations.Reply.List.Object
        public var url: String

        public init(data: [Stripe.TerminalLocation], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.TerminalLocation], hasMore: Bool, object: StripeContracts8.Terminal.Locations.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts8.Terminal.Locations.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case terminalLocation(Stripe.TerminalLocation)
        indirect case deletedTerminalLocation(Stripe.DeletedTerminalLocation)
        case other(JSON)
    }
}

extension StripeContracts8.Terminal.Locations.Reply {
    public enum Update: Hashable, Sendable, JSON.Coded {
        indirect case terminalLocation(Stripe.TerminalLocation)
        indirect case deletedTerminalLocation(Stripe.DeletedTerminalLocation)
        case other(JSON)
    }
}

extension StripeContracts8.Terminal.Locations.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts8.Terminal.Locations.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts8.Terminal.Locations.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Terminal.Locations.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.Locations.Request.Create {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var country: String
        public var city: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(country: String, city: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.country = country
            self.city = city
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts8.Terminal.Locations.Request.Create {
    @Form(keys: .snake)
    public struct AddressKana: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension StripeContracts8.Terminal.Locations.Request.Create {
    @Form(keys: .snake)
    public struct AddressKanji: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension StripeContracts8.Terminal.Locations.Reply.Get {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("terminal.location") {
                    return .deletedTerminalLocation(try Stripe.DeletedTerminalLocation.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("terminal.location") { return .terminalLocation(try Stripe.TerminalLocation.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .terminalLocation(let value): try Stripe.TerminalLocation.coder.json(value)
                case .deletedTerminalLocation(let value): try Stripe.DeletedTerminalLocation.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension StripeContracts8.Terminal.Locations.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Terminal.Locations.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.Locations.Request.Update {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts8.Terminal.Locations.Request.Update {
    @Form(keys: .snake)
    public struct AddressKana: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension StripeContracts8.Terminal.Locations.Request.Update {
    @Form(keys: .snake)
    public struct AddressKanji: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension StripeContracts8.Terminal.Locations.Reply.Update {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("terminal.location") {
                    return .deletedTerminalLocation(try Stripe.DeletedTerminalLocation.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("terminal.location") { return .terminalLocation(try Stripe.TerminalLocation.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .terminalLocation(let value): try Stripe.TerminalLocation.coder.json(value)
                case .deletedTerminalLocation(let value): try Stripe.DeletedTerminalLocation.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
