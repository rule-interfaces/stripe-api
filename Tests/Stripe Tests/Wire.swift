import Stripe
import Synchronization

enum Wire {
    struct Asked: Equatable, Sendable {
        var method: HTTP.Method
        var reference: String
        var body: String = ""
        var key: String?
    }

    static func answering(_ status: HTTP.Status, _ body: String = "") -> Stripe.Path {
        Stripe.Path(
            Stripe.API(sending: { _ in
                var response = HTTP.Router.Response(status: status)
                response.content = body.isEmpty ? nil : [Byte](utf8: body)
                return response
            })
        )
    }

    static func asked(_ call: (Stripe.Path) async throws -> Void) async throws -> Asked {
        // SAFETY: held for one write by the answer and one read after it, and guards only the request it holds.
        let sent = Mutex<Asked?>(nil)
        let api = Stripe.API(sending: { request in
            let asked = Asked(
                method: request.method,
                reference: request.target.reference ?? "",
                body: String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self),
                key: request.headers[.init(unchecked: "Idempotency-Key")].first?.text
            )
            sent.withLock { $0 = asked }
            return HTTP.Router.Response(status: .internalServerError)
        })
        do throws(any Swift.Error) {
            try await call(Stripe.Path(api))
        } catch is Stripe.Failure {}
        guard let asked = sent.withLock({ $0 }) else { throw Stripe.Failure.unreachable }
        return asked
    }
}
