public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_5
public import Stripe_Types_6

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsCard: Hashable, Sendable, JSON.Coded {
        public var expMonth: Int64
        public var expYear: Int64
        public var amountAuthorized: Int64?
        public var authorizationCode: String?
        public var brand: String?
        public var captureBefore: Int64?
        public var checks: Stripe.PaymentMethodDetailsCardChecks?
        public var country: String?
        public var electronicCommerceIndicator: String?
        public var extendedAuthorization: Stripe.PaymentFlowsPrivatePaymentMethodsCardDetailsApiResourceEnterpriseFeaturesExtendedAuthorizationExtendedAuthorization?
        public var fingerprint: String?
        public var funding: String?
        public var incrementalAuthorization: Stripe.PaymentFlowsPrivatePaymentMethodsCardDetailsApiResourceEnterpriseFeaturesIncrementalAuthorizationIncrementalAuthorization?
        public var installments: Stripe.PaymentMethodDetailsCardInstallments?
        public var last4: String?
        public var mandate: Stripe.Expandable<Stripe.Mandate>?
        public var multicapture: Stripe.PaymentFlowsPrivatePaymentMethodsCardDetailsApiResourceMulticapture?
        public var network: String?
        public var networkToken: Stripe.PaymentMethodDetailsCardNetworkToken?
        public var networkTransactionId: String?
        public var overcapture: Stripe.PaymentFlowsPrivatePaymentMethodsCardDetailsApiResourceEnterpriseFeaturesOvercaptureOvercapture?
        public var regulatedStatus: Stripe.PaymentMethodDetailsCard.RegulatedStatus?
        public var setupCredentialUsage: Stripe.PaymentMethodDetailsCard.SetupCredentialUsage?
        public var storedCredentialUsage: Stripe.PaymentMethodDetailsCard.StoredCredentialUsage?
        public var threeDSecure: Stripe.ThreeDSecureDetailsCharge?
        public var transactionLinkId: String?
        public var wallet: Stripe.PaymentMethodDetailsCardWallet?

        @inline(never)
        public init(
            expMonth: Int64,
            expYear: Int64,
            amountAuthorized: Int64? = nil,
            authorizationCode: String? = nil,
            brand: String? = nil,
            captureBefore: Int64? = nil,
            checks: Stripe.PaymentMethodDetailsCardChecks? = nil,
            country: String? = nil,
            electronicCommerceIndicator: String? = nil,
            extendedAuthorization: Stripe.PaymentFlowsPrivatePaymentMethodsCardDetailsApiResourceEnterpriseFeaturesExtendedAuthorizationExtendedAuthorization? = nil,
            fingerprint: String? = nil,
            funding: String? = nil,
            incrementalAuthorization: Stripe.PaymentFlowsPrivatePaymentMethodsCardDetailsApiResourceEnterpriseFeaturesIncrementalAuthorizationIncrementalAuthorization? = nil,
            installments: Stripe.PaymentMethodDetailsCardInstallments? = nil,
            last4: String? = nil,
            mandate: Stripe.Expandable<Stripe.Mandate>? = nil,
            multicapture: Stripe.PaymentFlowsPrivatePaymentMethodsCardDetailsApiResourceMulticapture? = nil,
            network: String? = nil,
            networkToken: Stripe.PaymentMethodDetailsCardNetworkToken? = nil,
            networkTransactionId: String? = nil,
            overcapture: Stripe.PaymentFlowsPrivatePaymentMethodsCardDetailsApiResourceEnterpriseFeaturesOvercaptureOvercapture? = nil,
            regulatedStatus: Stripe.PaymentMethodDetailsCard.RegulatedStatus? = nil,
            setupCredentialUsage: Stripe.PaymentMethodDetailsCard.SetupCredentialUsage? = nil,
            storedCredentialUsage: Stripe.PaymentMethodDetailsCard.StoredCredentialUsage? = nil,
            threeDSecure: Stripe.ThreeDSecureDetailsCharge? = nil,
            transactionLinkId: String? = nil,
            wallet: Stripe.PaymentMethodDetailsCardWallet? = nil
        ) {
            self.expMonth = expMonth
            self.expYear = expYear
            self.amountAuthorized = amountAuthorized
            self.authorizationCode = authorizationCode
            self.brand = brand
            self.captureBefore = captureBefore
            self.checks = checks
            self.country = country
            self.electronicCommerceIndicator = electronicCommerceIndicator
            self.extendedAuthorization = extendedAuthorization
            self.fingerprint = fingerprint
            self.funding = funding
            self.incrementalAuthorization = incrementalAuthorization
            self.installments = installments
            self.last4 = last4
            self.mandate = mandate
            self.multicapture = multicapture
            self.network = network
            self.networkToken = networkToken
            self.networkTransactionId = networkTransactionId
            self.overcapture = overcapture
            self.regulatedStatus = regulatedStatus
            self.setupCredentialUsage = setupCredentialUsage
            self.storedCredentialUsage = storedCredentialUsage
            self.threeDSecure = threeDSecure
            self.transactionLinkId = transactionLinkId
            self.wallet = wallet
        }
    }
}

extension Stripe.PaymentMethodDetailsCard.RegulatedStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "regulated": .regulated
            case "unregulated": .unregulated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .regulated: "regulated"
        case .unregulated: "unregulated"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodDetailsCard.SetupCredentialUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "installment": .installment
            case "recurring": .recurring
            case "unscheduled": .unscheduled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .installment: "installment"
        case .recurring: "recurring"
        case .unscheduled: "unscheduled"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodDetailsCard.StoredCredentialUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "installment": .installment
            case "recurring": .recurring
            case "unscheduled": .unscheduled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .installment: "installment"
        case .recurring: "recurring"
        case .unscheduled: "unscheduled"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodDetailsCard {
    public enum RegulatedStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case regulated
        case unregulated
        case other(String)
    }
}

extension Stripe.PaymentMethodDetailsCard {
    public enum SetupCredentialUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case installment
        case recurring
        case unscheduled
        case other(String)
    }
}

extension Stripe.PaymentMethodDetailsCard {
    public enum StoredCredentialUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case installment
        case recurring
        case unscheduled
        case other(String)
    }
}
