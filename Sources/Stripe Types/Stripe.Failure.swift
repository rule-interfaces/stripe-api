public import IETF_RFC_9110
public import Stripe_Types_1
public import Stripe_Types_7

extension Stripe {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        indirect case refused(Stripe.ApiErrors?, IETF.RFC.`9110`.Status)
        case unreachable
        case unreadable
    }
}
