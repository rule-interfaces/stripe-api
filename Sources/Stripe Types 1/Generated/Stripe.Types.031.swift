public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedTerminalReader: Hashable, Sendable, JSON.Coded {
        public let deleted: Stripe.DeletedTerminalReader.Deleted
        public var id: String
        public let object: Stripe.DeletedTerminalReader.Object
        public var deviceType: Stripe.DeletedTerminalReader.DeviceType?
        public var serialNumber: String?

        public init(id: String, deviceType: Stripe.DeletedTerminalReader.DeviceType? = nil, serialNumber: String? = nil) {
            self.id = id
            self.deviceType = deviceType
            self.serialNumber = serialNumber
            self.deleted = .`true`
            self.object = .terminalReader
        }

        private init(
            deleted: Stripe.DeletedTerminalReader.Deleted,
            id: String,
            object: Stripe.DeletedTerminalReader.Object,
            deviceType: Stripe.DeletedTerminalReader.DeviceType?,
            serialNumber: String?
        ) {
            self.deleted = deleted
            self.id = id
            self.object = object
            self.deviceType = deviceType
            self.serialNumber = serialNumber
        }
    }
}

extension Stripe.DeletedTerminalReader.Deleted {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension Stripe.DeletedTerminalReader.DeviceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bbpos_chipper2x": .bbposChipper2x
            case "bbpos_wisepad3": .bbposWisepad3
            case "bbpos_wisepos_e": .bbposWiseposE
            case "mobile_phone_reader": .mobilePhoneReader
            case "simulated_stripe_s700": .simulatedStripeS700
            case "simulated_stripe_s710": .simulatedStripeS710
            case "simulated_stripe_t600": .simulatedStripeT600
            case "simulated_verifone_m425": .simulatedVerifoneM425
            case "simulated_verifone_p630": .simulatedVerifoneP630
            case "simulated_verifone_ux700": .simulatedVerifoneUx700
            case "simulated_verifone_v660p": .simulatedVerifoneV660p
            case "simulated_wisepos_e": .simulatedWiseposE
            case "stripe_m2": .stripeM2
            case "stripe_s700": .stripeS700
            case "stripe_s700_devkit": .stripeS700Devkit
            case "stripe_s710": .stripeS710
            case "stripe_s710_devkit": .stripeS710Devkit
            case "stripe_t600": .stripeT600
            case "stripe_t600_devkit": .stripeT600Devkit
            case "verifone_P400": .verifoneP400
            case "verifone_m425": .verifoneM425
            case "verifone_p630": .verifoneP630
            case "verifone_ux700": .verifoneUx700
            case "verifone_ux700_devkit": .verifoneUx700Devkit
            case "verifone_v660p": .verifoneV660p
            case "verifone_v660p_devkit": .verifoneV660pDevkit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bbposChipper2x: "bbpos_chipper2x"
        case .bbposWisepad3: "bbpos_wisepad3"
        case .bbposWiseposE: "bbpos_wisepos_e"
        case .mobilePhoneReader: "mobile_phone_reader"
        case .simulatedStripeS700: "simulated_stripe_s700"
        case .simulatedStripeS710: "simulated_stripe_s710"
        case .simulatedStripeT600: "simulated_stripe_t600"
        case .simulatedVerifoneM425: "simulated_verifone_m425"
        case .simulatedVerifoneP630: "simulated_verifone_p630"
        case .simulatedVerifoneUx700: "simulated_verifone_ux700"
        case .simulatedVerifoneV660p: "simulated_verifone_v660p"
        case .simulatedWiseposE: "simulated_wisepos_e"
        case .stripeM2: "stripe_m2"
        case .stripeS700: "stripe_s700"
        case .stripeS700Devkit: "stripe_s700_devkit"
        case .stripeS710: "stripe_s710"
        case .stripeS710Devkit: "stripe_s710_devkit"
        case .stripeT600: "stripe_t600"
        case .stripeT600Devkit: "stripe_t600_devkit"
        case .verifoneP400: "verifone_P400"
        case .verifoneM425: "verifone_m425"
        case .verifoneP630: "verifone_p630"
        case .verifoneUx700: "verifone_ux700"
        case .verifoneUx700Devkit: "verifone_ux700_devkit"
        case .verifoneV660p: "verifone_v660p"
        case .verifoneV660pDevkit: "verifone_v660p_devkit"
        case .other(let value): value
        }
    }
}

extension Stripe.DeletedTerminalReader.Object {
    public var description: String { rawValue }
}

extension Stripe.DeletedTerminalReader {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Stripe.DeletedTerminalReader {
    public enum DeviceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bbposChipper2x
        case bbposWisepad3
        case bbposWiseposE
        case mobilePhoneReader
        case simulatedStripeS700
        case simulatedStripeS710
        case simulatedStripeT600
        case simulatedVerifoneM425
        case simulatedVerifoneP630
        case simulatedVerifoneUx700
        case simulatedVerifoneV660p
        case simulatedWiseposE
        case stripeM2
        case stripeS700
        case stripeS700Devkit
        case stripeS710
        case stripeS710Devkit
        case stripeT600
        case stripeT600Devkit
        case verifoneP400
        case verifoneM425
        case verifoneP630
        case verifoneUx700
        case verifoneUx700Devkit
        case verifoneV660p
        case verifoneV660pDevkit
        case other(String)
    }
}

extension Stripe.DeletedTerminalReader {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case terminalReader = "terminal.reader"
    }
}
