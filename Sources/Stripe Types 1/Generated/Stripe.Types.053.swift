public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankConnectionsResourceAccountNumberDetails: Hashable, Sendable, JSON.Coded {
        public var identifierType: Stripe.BankConnectionsResourceAccountNumberDetails.IdentifierType
        public var status: Stripe.BankConnectionsResourceAccountNumberDetails.Status
        public var supportedNetworks: [String]
        public var expectedExpiryDate: Int64?

        public init(
            identifierType: Stripe.BankConnectionsResourceAccountNumberDetails.IdentifierType,
            status: Stripe.BankConnectionsResourceAccountNumberDetails.Status,
            supportedNetworks: [String],
            expectedExpiryDate: Int64? = nil
        ) {
            self.identifierType = identifierType
            self.status = status
            self.supportedNetworks = supportedNetworks
            self.expectedExpiryDate = expectedExpiryDate
        }
    }
}

extension Stripe.BankConnectionsResourceAccountNumberDetails.IdentifierType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account_number": .accountNumber
            case "tokenized_account_number": .tokenizedAccountNumber
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountNumber: "account_number"
        case .tokenizedAccountNumber: "tokenized_account_number"
        case .other(let value): value
        }
    }
}

extension Stripe.BankConnectionsResourceAccountNumberDetails.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deactivated": .deactivated
            case "expired": .expired
            case "pending": .pending
            case "transactable": .transactable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deactivated: "deactivated"
        case .expired: "expired"
        case .pending: "pending"
        case .transactable: "transactable"
        case .other(let value): value
        }
    }
}

extension Stripe.BankConnectionsResourceAccountNumberDetails {
    public enum IdentifierType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountNumber
        case tokenizedAccountNumber
        case other(String)
    }
}

extension Stripe.BankConnectionsResourceAccountNumberDetails {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deactivated
        case expired
        case pending
        case transactable
        case other(String)
    }
}
