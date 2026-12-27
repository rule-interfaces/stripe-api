public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Stripe {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct Payouts: Payouts.Interface, Sendable {
        public protocol Interface {
            func list(_ page: Stripe.Payout.Page) async throws(Stripe.Failure) -> Stripe.List<Stripe.Payout>
        }
    }
}

extension Stripe.Payouts: HTTP.Interface {}

extension Stripe.Payouts.List.Input: JSON.Coded {}
