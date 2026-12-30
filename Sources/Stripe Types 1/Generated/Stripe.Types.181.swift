public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MandateBacsDebit: Hashable, Sendable, JSON.Coded {
        public var networkStatus: Stripe.MandateBacsDebit.NetworkStatus
        public var reference: String
        public var url: String
        public var displayName: String?
        public var revocationReason: Stripe.MandateBacsDebit.RevocationReason?
        public var serviceUserNumber: String?

        public init(
            networkStatus: Stripe.MandateBacsDebit.NetworkStatus,
            reference: String,
            url: String,
            displayName: String? = nil,
            revocationReason: Stripe.MandateBacsDebit.RevocationReason? = nil,
            serviceUserNumber: String? = nil
        ) {
            self.networkStatus = networkStatus
            self.reference = reference
            self.url = url
            self.displayName = displayName
            self.revocationReason = revocationReason
            self.serviceUserNumber = serviceUserNumber
        }
    }
}

extension Stripe.MandateBacsDebit.NetworkStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accepted": .accepted
            case "pending": .pending
            case "refused": .refused
            case "revoked": .revoked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accepted: "accepted"
        case .pending: "pending"
        case .refused: "refused"
        case .revoked: "revoked"
        case .other(let value): value
        }
    }
}

extension Stripe.MandateBacsDebit.RevocationReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account_closed": .accountClosed
            case "bank_account_restricted": .bankAccountRestricted
            case "bank_ownership_changed": .bankOwnershipChanged
            case "could_not_process": .couldNotProcess
            case "debit_not_authorized": .debitNotAuthorized
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountClosed: "account_closed"
        case .bankAccountRestricted: "bank_account_restricted"
        case .bankOwnershipChanged: "bank_ownership_changed"
        case .couldNotProcess: "could_not_process"
        case .debitNotAuthorized: "debit_not_authorized"
        case .other(let value): value
        }
    }
}

extension Stripe.MandateBacsDebit {
    public enum NetworkStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case pending
        case refused
        case revoked
        case other(String)
    }
}

extension Stripe.MandateBacsDebit {
    public enum RevocationReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountClosed
        case bankAccountRestricted
        case bankOwnershipChanged
        case couldNotProcess
        case debitNotAuthorized
        case other(String)
    }
}
