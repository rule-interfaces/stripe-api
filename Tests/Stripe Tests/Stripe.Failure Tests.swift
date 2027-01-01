import Standard_Library_Extensions_Test_Support
import Stripe
import Testing

@Suite(.hang)
struct `Stripe.Failure Tests` {
    struct Down: Swift.Error {}

    static func refusal(_ status: HTTP.Status, _ body: String) async -> Stripe.Failure? {
        do throws(Stripe.Failure) {
            _ = try await Wire.answering(status, body).coupon("a").get()
            return nil
        } catch {
            return error
        }
    }

    @Test
    func `a refusal is Stripe's own error and its status, also where the status comes alone`() async {
        let body = #"{"error":{"type":"invalid_request_error","code":"resource_missing","message":"No such coupon: 'a'","param":"id"}}"#
        let error = Stripe.ApiErrors(type: .invalidRequestError, code: "resource_missing", message: "No such coupon: 'a'", param: "id")
        #expect(await Self.refusal(.notFound, body) == .refused(error, .notFound))
        #expect(await Self.refusal(.serviceUnavailable, "") == .refused(nil, .serviceUnavailable))
        #expect(await Self.refusal(.badGateway, "<html>") == .refused(nil, .badGateway))
    }

    @Test
    func `the message of a declined card is kept where the object beside it cannot be read`() async {
        let body = #"{"error":{"type":"card_error","decline_code":"generic_decline","message":"Your card was declined.","payment_intent":{"id":7}}}"#
        guard case .refused(let error?, _) = await Self.refusal(.init(402), body) else {
            Issue.record("the refusal lost Stripe's error")
            return
        }
        #expect(error.message == "Your card was declined.")
        #expect(error.declineCode == "generic_decline")
        #expect(error.paymentIntent == nil)
    }

    @Test
    func `a call Stripe never answered fails apart from one whose answer cannot be read`() async {
        let down = Stripe.Path(Stripe.API(sending: { _ throws(Down) in throw Down() }))
        await #expect(throws: Stripe.Failure.unreachable) { try await down.coupon("a").get() }
        await #expect(throws: Stripe.Failure.unreadable) { try await Wire.answering(.ok).coupon("a").get() }
    }
}
