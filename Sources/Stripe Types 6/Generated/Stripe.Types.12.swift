public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingCard: Hashable, Sendable, JSON.Coded {
        public var brand: String
        public var cardholder: Stripe.IssuingCardholder
        public var created: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var expMonth: Int64
        public var expYear: Int64
        public var id: String
        public var last4: String
        public var livemode: Bool
        public var metadata: [String: String]
        public let object: Stripe.IssuingCard.Object
        public var spendingControls: Stripe.IssuingCardAuthorizationControls
        public var status: Stripe.IssuingCard.Status
        public var type: Stripe.IssuingCard.TypeValue
        public var cancellationReason: Stripe.IssuingCard.CancellationReason?
        public var cvc: String?
        public var financialAccount: String?
        public var latestFraudWarning: Stripe.IssuingCardFraudWarning?
        public var lifecycleControls: Stripe.IssuingCardLifecycleControls?
        public var number: String?
        public var personalizationDesign: Stripe.Expandable<Stripe.IssuingPersonalizationDesign>?
        public var replacedBy: Stripe.Expandable<Stripe.IssuingCard>?
        public var replacementFor: Stripe.Expandable<Stripe.IssuingCard>?
        public var replacementReason: Stripe.IssuingCard.ReplacementReason?
        public var secondLine: String?
        public var shipping: Stripe.IssuingCardShipping?
        public var wallets: Stripe.IssuingCardWallets?

        @inline(never)
        public init(
            brand: String,
            cardholder: Stripe.IssuingCardholder,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            expMonth: Int64,
            expYear: Int64,
            id: String,
            last4: String,
            livemode: Bool,
            metadata: [String: String],
            spendingControls: Stripe.IssuingCardAuthorizationControls,
            status: Stripe.IssuingCard.Status,
            type: Stripe.IssuingCard.TypeValue,
            cancellationReason: Stripe.IssuingCard.CancellationReason? = nil,
            cvc: String? = nil,
            financialAccount: String? = nil,
            latestFraudWarning: Stripe.IssuingCardFraudWarning? = nil,
            lifecycleControls: Stripe.IssuingCardLifecycleControls? = nil,
            number: String? = nil,
            personalizationDesign: Stripe.Expandable<Stripe.IssuingPersonalizationDesign>? = nil,
            replacedBy: Stripe.Expandable<Stripe.IssuingCard>? = nil,
            replacementFor: Stripe.Expandable<Stripe.IssuingCard>? = nil,
            replacementReason: Stripe.IssuingCard.ReplacementReason? = nil,
            secondLine: String? = nil,
            shipping: Stripe.IssuingCardShipping? = nil,
            wallets: Stripe.IssuingCardWallets? = nil
        ) {
            self.brand = brand
            self.cardholder = cardholder
            self.created = created
            self.currency = currency
            self.expMonth = expMonth
            self.expYear = expYear
            self.id = id
            self.last4 = last4
            self.livemode = livemode
            self.metadata = metadata
            self.spendingControls = spendingControls
            self.status = status
            self.type = type
            self.cancellationReason = cancellationReason
            self.cvc = cvc
            self.financialAccount = financialAccount
            self.latestFraudWarning = latestFraudWarning
            self.lifecycleControls = lifecycleControls
            self.number = number
            self.personalizationDesign = personalizationDesign
            self.replacedBy = replacedBy
            self.replacementFor = replacementFor
            self.replacementReason = replacementReason
            self.secondLine = secondLine
            self.shipping = shipping
            self.wallets = wallets
            self.object = .issuingCard
        }

        private init(
            brand: String,
            cardholder: Stripe.IssuingCardholder,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            expMonth: Int64,
            expYear: Int64,
            id: String,
            last4: String,
            livemode: Bool,
            metadata: [String: String],
            object: Stripe.IssuingCard.Object,
            spendingControls: Stripe.IssuingCardAuthorizationControls,
            status: Stripe.IssuingCard.Status,
            type: Stripe.IssuingCard.TypeValue,
            cancellationReason: Stripe.IssuingCard.CancellationReason?,
            cvc: String?,
            financialAccount: String?,
            latestFraudWarning: Stripe.IssuingCardFraudWarning?,
            lifecycleControls: Stripe.IssuingCardLifecycleControls?,
            number: String?,
            personalizationDesign: Stripe.Expandable<Stripe.IssuingPersonalizationDesign>?,
            replacedBy: Stripe.Expandable<Stripe.IssuingCard>?,
            replacementFor: Stripe.Expandable<Stripe.IssuingCard>?,
            replacementReason: Stripe.IssuingCard.ReplacementReason?,
            secondLine: String?,
            shipping: Stripe.IssuingCardShipping?,
            wallets: Stripe.IssuingCardWallets?
        ) {
            self.brand = brand
            self.cardholder = cardholder
            self.created = created
            self.currency = currency
            self.expMonth = expMonth
            self.expYear = expYear
            self.id = id
            self.last4 = last4
            self.livemode = livemode
            self.metadata = metadata
            self.object = object
            self.spendingControls = spendingControls
            self.status = status
            self.type = type
            self.cancellationReason = cancellationReason
            self.cvc = cvc
            self.financialAccount = financialAccount
            self.latestFraudWarning = latestFraudWarning
            self.lifecycleControls = lifecycleControls
            self.number = number
            self.personalizationDesign = personalizationDesign
            self.replacedBy = replacedBy
            self.replacementFor = replacementFor
            self.replacementReason = replacementReason
            self.secondLine = secondLine
            self.shipping = shipping
            self.wallets = wallets
        }
    }
}

extension Stripe.IssuingCard.CancellationReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "design_rejected": .designRejected
            case "fulfillment_error": .fulfillmentError
            case "lost": .lost
            case "stolen": .stolen
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .designRejected: "design_rejected"
        case .fulfillmentError: "fulfillment_error"
        case .lost: "lost"
        case .stolen: "stolen"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingCard.Object {
    public var description: String { rawValue }
}

extension Stripe.IssuingCard.ReplacementReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "damaged": .damaged
            case "expired": .expired
            case "fulfillment_error": .fulfillmentError
            case "lost": .lost
            case "stolen": .stolen
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .damaged: "damaged"
        case .expired: "expired"
        case .fulfillmentError: "fulfillment_error"
        case .lost: "lost"
        case .stolen: "stolen"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingCard.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "canceled": .canceled
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .canceled: "canceled"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingCard.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "physical": .physical
            case "virtual": .virtual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .physical: "physical"
        case .virtual: "virtual"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingCard {
    public enum CancellationReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case designRejected
        case fulfillmentError
        case lost
        case stolen
        case other(String)
    }
}

extension Stripe.IssuingCard {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case issuingCard = "issuing.card"
    }
}

extension Stripe.IssuingCard {
    public enum ReplacementReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case damaged
        case expired
        case fulfillmentError
        case lost
        case stolen
        case other(String)
    }
}

extension Stripe.IssuingCard {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case canceled
        case inactive
        case other(String)
    }
}

extension Stripe.IssuingCard {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case physical
        case virtual
        case other(String)
    }
}
