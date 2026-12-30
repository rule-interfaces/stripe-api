public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeDSecureStandaloneResourceOutcomeDetails: Hashable, Sendable, JSON.Coded {
        public var protocolVersion: Stripe.ThreeDSecureStandaloneResourceOutcomeDetails.ProtocolVersion
        public var threeDsServerTransactionId: String
        public var acsTransactionId: String?
        public var ares: String?
        public var aresTransStatus: Stripe.ThreeDSecureStandaloneResourceOutcomeDetails.AresTransStatus?
        public var cryptogram: String?
        public var dsTransactionId: String?
        public var eci: String?
        public var networkDetails: Stripe.ThreeDSecureStandaloneResourceNetworkDetails?
        public var requestorChallengeIndicator: Stripe.ThreeDSecureStandaloneResourceOutcomeDetails.RequestorChallengeIndicator?
        public var rreq: String?
        public var rreqTransStatus: Stripe.ThreeDSecureStandaloneResourceOutcomeDetails.RreqTransStatus?

        public init(
            protocolVersion: Stripe.ThreeDSecureStandaloneResourceOutcomeDetails.ProtocolVersion,
            threeDsServerTransactionId: String,
            acsTransactionId: String? = nil,
            ares: String? = nil,
            aresTransStatus: Stripe.ThreeDSecureStandaloneResourceOutcomeDetails.AresTransStatus? = nil,
            cryptogram: String? = nil,
            dsTransactionId: String? = nil,
            eci: String? = nil,
            networkDetails: Stripe.ThreeDSecureStandaloneResourceNetworkDetails? = nil,
            requestorChallengeIndicator: Stripe.ThreeDSecureStandaloneResourceOutcomeDetails.RequestorChallengeIndicator? = nil,
            rreq: String? = nil,
            rreqTransStatus: Stripe.ThreeDSecureStandaloneResourceOutcomeDetails.RreqTransStatus? = nil
        ) {
            self.protocolVersion = protocolVersion
            self.threeDsServerTransactionId = threeDsServerTransactionId
            self.acsTransactionId = acsTransactionId
            self.ares = ares
            self.aresTransStatus = aresTransStatus
            self.cryptogram = cryptogram
            self.dsTransactionId = dsTransactionId
            self.eci = eci
            self.networkDetails = networkDetails
            self.requestorChallengeIndicator = requestorChallengeIndicator
            self.rreq = rreq
            self.rreqTransStatus = rreqTransStatus
        }
    }
}

extension Stripe.ThreeDSecureStandaloneResourceOutcomeDetails.AresTransStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "A": .a
            case "C": .c
            case "D": .d
            case "I": .i
            case "N": .n
            case "R": .r
            case "S": .s
            case "U": .u
            case "Y": .y
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a: "A"
        case .c: "C"
        case .d: "D"
        case .i: "I"
        case .n: "N"
        case .r: "R"
        case .s: "S"
        case .u: "U"
        case .y: "Y"
        case .other(let value): value
        }
    }
}

extension Stripe.ThreeDSecureStandaloneResourceOutcomeDetails.ProtocolVersion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "2.1.0": ._210
            case "2.2.0": ._220
            case "2.3.1": ._231
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._210: "2.1.0"
        case ._220: "2.2.0"
        case ._231: "2.3.1"
        case .other(let value): value
        }
    }
}

extension Stripe.ThreeDSecureStandaloneResourceOutcomeDetails.RequestorChallengeIndicator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "01": ._01
            case "02": ._02
            case "03": ._03
            case "04": ._04
            case "05": ._05
            case "06": ._06
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._01: "01"
        case ._02: "02"
        case ._03: "03"
        case ._04: "04"
        case ._05: "05"
        case ._06: "06"
        case .other(let value): value
        }
    }
}

extension Stripe.ThreeDSecureStandaloneResourceOutcomeDetails.RreqTransStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "A": .a
            case "C": .c
            case "D": .d
            case "I": .i
            case "N": .n
            case "R": .r
            case "S": .s
            case "U": .u
            case "Y": .y
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a: "A"
        case .c: "C"
        case .d: "D"
        case .i: "I"
        case .n: "N"
        case .r: "R"
        case .s: "S"
        case .u: "U"
        case .y: "Y"
        case .other(let value): value
        }
    }
}

extension Stripe.ThreeDSecureStandaloneResourceOutcomeDetails {
    public enum AresTransStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a
        case c
        case d
        case i
        case n
        case r
        case s
        case u
        case y
        case other(String)
    }
}

extension Stripe.ThreeDSecureStandaloneResourceOutcomeDetails {
    public enum ProtocolVersion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _210
        case _220
        case _231
        case other(String)
    }
}

extension Stripe.ThreeDSecureStandaloneResourceOutcomeDetails {
    public enum RequestorChallengeIndicator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _01
        case _02
        case _03
        case _04
        case _05
        case _06
        case other(String)
    }
}

extension Stripe.ThreeDSecureStandaloneResourceOutcomeDetails {
    public enum RreqTransStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a
        case c
        case d
        case i
        case n
        case r
        case s
        case u
        case y
        case other(String)
    }
}
