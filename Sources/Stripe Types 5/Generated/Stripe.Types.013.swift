public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarValueList: Hashable, Sendable, JSON.Coded {
        public var alias: String
        public var created: Int64
        public var createdBy: String
        public var id: String
        public var itemType: Stripe.RadarValueList.ItemType
        public var listItems: Stripe.RadarValueList.ListItems
        public var livemode: Bool
        public var metadata: [String: String]
        public var name: String
        public let object: Stripe.RadarValueList.Object

        public init(
            alias: String,
            created: Int64,
            createdBy: String,
            id: String,
            itemType: Stripe.RadarValueList.ItemType,
            listItems: Stripe.RadarValueList.ListItems,
            livemode: Bool,
            metadata: [String: String],
            name: String
        ) {
            self.alias = alias
            self.created = created
            self.createdBy = createdBy
            self.id = id
            self.itemType = itemType
            self.listItems = listItems
            self.livemode = livemode
            self.metadata = metadata
            self.name = name
            self.object = .radarValueList
        }

        private init(
            alias: String,
            created: Int64,
            createdBy: String,
            id: String,
            itemType: Stripe.RadarValueList.ItemType,
            listItems: Stripe.RadarValueList.ListItems,
            livemode: Bool,
            metadata: [String: String],
            name: String,
            object: Stripe.RadarValueList.Object
        ) {
            self.alias = alias
            self.created = created
            self.createdBy = createdBy
            self.id = id
            self.itemType = itemType
            self.listItems = listItems
            self.livemode = livemode
            self.metadata = metadata
            self.name = name
            self.object = object
        }
    }
}

extension Stripe.RadarValueList.ItemType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account": .account
            case "card_bin": .cardBin
            case "card_fingerprint": .cardFingerprint
            case "case_sensitive_string": .caseSensitiveString
            case "country": .country
            case "crypto_fingerprint": .cryptoFingerprint
            case "customer_id": .customerId
            case "email": .email
            case "ip_address": .ipAddress
            case "sepa_debit_fingerprint": .sepaDebitFingerprint
            case "string": .string
            case "us_bank_account_fingerprint": .usBankAccountFingerprint
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "account"
        case .cardBin: "card_bin"
        case .cardFingerprint: "card_fingerprint"
        case .caseSensitiveString: "case_sensitive_string"
        case .country: "country"
        case .cryptoFingerprint: "crypto_fingerprint"
        case .customerId: "customer_id"
        case .email: "email"
        case .ipAddress: "ip_address"
        case .sepaDebitFingerprint: "sepa_debit_fingerprint"
        case .string: "string"
        case .usBankAccountFingerprint: "us_bank_account_fingerprint"
        case .other(let value): value
        }
    }
}

extension Stripe.RadarValueList.ListItems.Object {
    public var description: String { rawValue }
}

extension Stripe.RadarValueList.ListItems {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension Stripe.RadarValueList.Object {
    public var description: String { rawValue }
}

extension Stripe.RadarValueList {
    public enum ItemType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case cardBin
        case cardFingerprint
        case caseSensitiveString
        case country
        case cryptoFingerprint
        case customerId
        case email
        case ipAddress
        case sepaDebitFingerprint
        case string
        case usBankAccountFingerprint
        case other(String)
    }
}

extension Stripe.RadarValueList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListItems: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.RadarValueListItem]
        public var hasMore: Bool
        public let object: Stripe.RadarValueList.ListItems.Object
        public var url: String

        public init(data: [Stripe.RadarValueListItem], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.RadarValueListItem], hasMore: Bool, object: Stripe.RadarValueList.ListItems.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension Stripe.RadarValueList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case radarValueList = "radar.value_list"
    }
}
