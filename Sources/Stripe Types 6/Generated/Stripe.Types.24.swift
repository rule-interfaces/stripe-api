public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryFinancialAccount: Hashable, Sendable, JSON.Coded {
        public var balance: Stripe.TreasuryFinancialAccountsResourceBalance
        public var country: String
        public var created: Int64
        public var financialAddresses: [Stripe.TreasuryFinancialAccountsResourceFinancialAddress]
        public var id: String
        public var livemode: Bool
        public let object: Stripe.TreasuryFinancialAccount.Object
        public var status: Stripe.TreasuryFinancialAccount.Status
        public var statusDetails: Stripe.TreasuryFinancialAccountsResourceStatusDetails
        public var supportedCurrencies: [String]
        public var activeFeatures: [Stripe.TreasuryFinancialAccount.ActiveFeatures]?
        public var features: Stripe.TreasuryFinancialAccountFeatures?
        public var isDefault: Bool?
        public var metadata: [String: String]?
        public var nickname: String?
        public var pendingFeatures: [Stripe.TreasuryFinancialAccount.PendingFeatures]?
        public var platformRestrictions: Stripe.TreasuryFinancialAccountsResourcePlatformRestrictions?
        public var restrictedFeatures: [Stripe.TreasuryFinancialAccount.RestrictedFeatures]?

        @inline(never)
        public init(
            balance: Stripe.TreasuryFinancialAccountsResourceBalance,
            country: String,
            created: Int64,
            financialAddresses: [Stripe.TreasuryFinancialAccountsResourceFinancialAddress],
            id: String,
            livemode: Bool,
            status: Stripe.TreasuryFinancialAccount.Status,
            statusDetails: Stripe.TreasuryFinancialAccountsResourceStatusDetails,
            supportedCurrencies: [String],
            activeFeatures: [Stripe.TreasuryFinancialAccount.ActiveFeatures]? = nil,
            features: Stripe.TreasuryFinancialAccountFeatures? = nil,
            isDefault: Bool? = nil,
            metadata: [String: String]? = nil,
            nickname: String? = nil,
            pendingFeatures: [Stripe.TreasuryFinancialAccount.PendingFeatures]? = nil,
            platformRestrictions: Stripe.TreasuryFinancialAccountsResourcePlatformRestrictions? = nil,
            restrictedFeatures: [Stripe.TreasuryFinancialAccount.RestrictedFeatures]? = nil
        ) {
            self.balance = balance
            self.country = country
            self.created = created
            self.financialAddresses = financialAddresses
            self.id = id
            self.livemode = livemode
            self.status = status
            self.statusDetails = statusDetails
            self.supportedCurrencies = supportedCurrencies
            self.activeFeatures = activeFeatures
            self.features = features
            self.isDefault = isDefault
            self.metadata = metadata
            self.nickname = nickname
            self.pendingFeatures = pendingFeatures
            self.platformRestrictions = platformRestrictions
            self.restrictedFeatures = restrictedFeatures
            self.object = .treasuryFinancialAccount
        }

        private init(
            balance: Stripe.TreasuryFinancialAccountsResourceBalance,
            country: String,
            created: Int64,
            financialAddresses: [Stripe.TreasuryFinancialAccountsResourceFinancialAddress],
            id: String,
            livemode: Bool,
            object: Stripe.TreasuryFinancialAccount.Object,
            status: Stripe.TreasuryFinancialAccount.Status,
            statusDetails: Stripe.TreasuryFinancialAccountsResourceStatusDetails,
            supportedCurrencies: [String],
            activeFeatures: [Stripe.TreasuryFinancialAccount.ActiveFeatures]?,
            features: Stripe.TreasuryFinancialAccountFeatures?,
            isDefault: Bool?,
            metadata: [String: String]?,
            nickname: String?,
            pendingFeatures: [Stripe.TreasuryFinancialAccount.PendingFeatures]?,
            platformRestrictions: Stripe.TreasuryFinancialAccountsResourcePlatformRestrictions?,
            restrictedFeatures: [Stripe.TreasuryFinancialAccount.RestrictedFeatures]?
        ) {
            self.balance = balance
            self.country = country
            self.created = created
            self.financialAddresses = financialAddresses
            self.id = id
            self.livemode = livemode
            self.object = object
            self.status = status
            self.statusDetails = statusDetails
            self.supportedCurrencies = supportedCurrencies
            self.activeFeatures = activeFeatures
            self.features = features
            self.isDefault = isDefault
            self.metadata = metadata
            self.nickname = nickname
            self.pendingFeatures = pendingFeatures
            self.platformRestrictions = platformRestrictions
            self.restrictedFeatures = restrictedFeatures
        }
    }
}

extension Stripe.TreasuryFinancialAccount.ActiveFeatures {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "card_issuing": .cardIssuing
            case "deposit_insurance": .depositInsurance
            case "financial_addresses.aba": .financialAddressesAba
            case "financial_addresses.aba.forwarding": .financialAddressesAbaForwarding
            case "inbound_transfers.ach": .inboundTransfersAch
            case "intra_stripe_flows": .intraStripeFlows
            case "outbound_payments.ach": .outboundPaymentsAch
            case "outbound_payments.us_domestic_wire": .outboundPaymentsUsDomesticWire
            case "outbound_transfers.ach": .outboundTransfersAch
            case "outbound_transfers.us_domestic_wire": .outboundTransfersUsDomesticWire
            case "remote_deposit_capture": .remoteDepositCapture
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cardIssuing: "card_issuing"
        case .depositInsurance: "deposit_insurance"
        case .financialAddressesAba: "financial_addresses.aba"
        case .financialAddressesAbaForwarding: "financial_addresses.aba.forwarding"
        case .inboundTransfersAch: "inbound_transfers.ach"
        case .intraStripeFlows: "intra_stripe_flows"
        case .outboundPaymentsAch: "outbound_payments.ach"
        case .outboundPaymentsUsDomesticWire: "outbound_payments.us_domestic_wire"
        case .outboundTransfersAch: "outbound_transfers.ach"
        case .outboundTransfersUsDomesticWire: "outbound_transfers.us_domestic_wire"
        case .remoteDepositCapture: "remote_deposit_capture"
        case .other(let value): value
        }
    }
}

extension Stripe.TreasuryFinancialAccount.Object {
    public var description: String { rawValue }
}

extension Stripe.TreasuryFinancialAccount.PendingFeatures {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "card_issuing": .cardIssuing
            case "deposit_insurance": .depositInsurance
            case "financial_addresses.aba": .financialAddressesAba
            case "financial_addresses.aba.forwarding": .financialAddressesAbaForwarding
            case "inbound_transfers.ach": .inboundTransfersAch
            case "intra_stripe_flows": .intraStripeFlows
            case "outbound_payments.ach": .outboundPaymentsAch
            case "outbound_payments.us_domestic_wire": .outboundPaymentsUsDomesticWire
            case "outbound_transfers.ach": .outboundTransfersAch
            case "outbound_transfers.us_domestic_wire": .outboundTransfersUsDomesticWire
            case "remote_deposit_capture": .remoteDepositCapture
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cardIssuing: "card_issuing"
        case .depositInsurance: "deposit_insurance"
        case .financialAddressesAba: "financial_addresses.aba"
        case .financialAddressesAbaForwarding: "financial_addresses.aba.forwarding"
        case .inboundTransfersAch: "inbound_transfers.ach"
        case .intraStripeFlows: "intra_stripe_flows"
        case .outboundPaymentsAch: "outbound_payments.ach"
        case .outboundPaymentsUsDomesticWire: "outbound_payments.us_domestic_wire"
        case .outboundTransfersAch: "outbound_transfers.ach"
        case .outboundTransfersUsDomesticWire: "outbound_transfers.us_domestic_wire"
        case .remoteDepositCapture: "remote_deposit_capture"
        case .other(let value): value
        }
    }
}

extension Stripe.TreasuryFinancialAccount.RestrictedFeatures {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "card_issuing": .cardIssuing
            case "deposit_insurance": .depositInsurance
            case "financial_addresses.aba": .financialAddressesAba
            case "financial_addresses.aba.forwarding": .financialAddressesAbaForwarding
            case "inbound_transfers.ach": .inboundTransfersAch
            case "intra_stripe_flows": .intraStripeFlows
            case "outbound_payments.ach": .outboundPaymentsAch
            case "outbound_payments.us_domestic_wire": .outboundPaymentsUsDomesticWire
            case "outbound_transfers.ach": .outboundTransfersAch
            case "outbound_transfers.us_domestic_wire": .outboundTransfersUsDomesticWire
            case "remote_deposit_capture": .remoteDepositCapture
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cardIssuing: "card_issuing"
        case .depositInsurance: "deposit_insurance"
        case .financialAddressesAba: "financial_addresses.aba"
        case .financialAddressesAbaForwarding: "financial_addresses.aba.forwarding"
        case .inboundTransfersAch: "inbound_transfers.ach"
        case .intraStripeFlows: "intra_stripe_flows"
        case .outboundPaymentsAch: "outbound_payments.ach"
        case .outboundPaymentsUsDomesticWire: "outbound_payments.us_domestic_wire"
        case .outboundTransfersAch: "outbound_transfers.ach"
        case .outboundTransfersUsDomesticWire: "outbound_transfers.us_domestic_wire"
        case .remoteDepositCapture: "remote_deposit_capture"
        case .other(let value): value
        }
    }
}

extension Stripe.TreasuryFinancialAccount.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "closed": .closed
            case "open": .open
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .closed: "closed"
        case .open: "open"
        case .other(let value): value
        }
    }
}

extension Stripe.TreasuryFinancialAccount {
    public enum ActiveFeatures: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cardIssuing
        case depositInsurance
        case financialAddressesAba
        case financialAddressesAbaForwarding
        case inboundTransfersAch
        case intraStripeFlows
        case outboundPaymentsAch
        case outboundPaymentsUsDomesticWire
        case outboundTransfersAch
        case outboundTransfersUsDomesticWire
        case remoteDepositCapture
        case other(String)
    }
}

extension Stripe.TreasuryFinancialAccount {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case treasuryFinancialAccount = "treasury.financial_account"
    }
}

extension Stripe.TreasuryFinancialAccount {
    public enum PendingFeatures: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cardIssuing
        case depositInsurance
        case financialAddressesAba
        case financialAddressesAbaForwarding
        case inboundTransfersAch
        case intraStripeFlows
        case outboundPaymentsAch
        case outboundPaymentsUsDomesticWire
        case outboundTransfersAch
        case outboundTransfersUsDomesticWire
        case remoteDepositCapture
        case other(String)
    }
}

extension Stripe.TreasuryFinancialAccount {
    public enum RestrictedFeatures: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cardIssuing
        case depositInsurance
        case financialAddressesAba
        case financialAddressesAbaForwarding
        case inboundTransfersAch
        case intraStripeFlows
        case outboundPaymentsAch
        case outboundPaymentsUsDomesticWire
        case outboundTransfersAch
        case outboundTransfersUsDomesticWire
        case remoteDepositCapture
        case other(String)
    }
}

extension Stripe.TreasuryFinancialAccount {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case closed
        case open
        case other(String)
    }
}
