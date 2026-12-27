public import Amazon_SQS

extension Amazon.SQS.API {
    public enum Laws {}
}

extension Amazon.SQS.API.Laws {
    public static func reads(_ call: Amazon.SQS.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SQS.API.router)
    }
}
