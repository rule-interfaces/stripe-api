public import Stripe

extension Stripe.ApiErrors {
    public static func missing(_ id: String, kind: String = "checkout.session") -> Self {
        Self(type: .invalidRequestError, code: "resource_missing", message: "No such \(kind): '\(id)'", param: "id")
    }

    static func invalid(_ param: String, _ message: String? = nil, code: String? = nil) -> Self {
        Self(type: .invalidRequestError, code: code, message: message ?? param, param: param)
    }
}
