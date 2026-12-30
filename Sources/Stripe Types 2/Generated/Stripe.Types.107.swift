public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryFinancialAccountsResourcePlatformRestrictions: Hashable, Sendable, JSON.Coded {
        public var inboundFlows: Stripe.TreasuryFinancialAccountsResourcePlatformRestrictions.InboundFlows?
        public var outboundFlows: Stripe.TreasuryFinancialAccountsResourcePlatformRestrictions.OutboundFlows?

        public init(
            inboundFlows: Stripe.TreasuryFinancialAccountsResourcePlatformRestrictions.InboundFlows? = nil,
            outboundFlows: Stripe.TreasuryFinancialAccountsResourcePlatformRestrictions.OutboundFlows? = nil
        ) {
            self.inboundFlows = inboundFlows
            self.outboundFlows = outboundFlows
        }
    }
}

extension Stripe.TreasuryFinancialAccountsResourcePlatformRestrictions.InboundFlows {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "restricted": .restricted
            case "unrestricted": .unrestricted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .restricted: "restricted"
        case .unrestricted: "unrestricted"
        case .other(let value): value
        }
    }
}

extension Stripe.TreasuryFinancialAccountsResourcePlatformRestrictions.OutboundFlows {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "restricted": .restricted
            case "unrestricted": .unrestricted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .restricted: "restricted"
        case .unrestricted: "unrestricted"
        case .other(let value): value
        }
    }
}

extension Stripe.TreasuryFinancialAccountsResourcePlatformRestrictions {
    public enum InboundFlows: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case restricted
        case unrestricted
        case other(String)
    }
}

extension Stripe.TreasuryFinancialAccountsResourcePlatformRestrictions {
    public enum OutboundFlows: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case restricted
        case unrestricted
        case other(String)
    }
}
