import Amazon_SQS
import Amazon_SQS_Test_Support
import Testing

@Suite struct `Amazon.SQS.API.Laws Tests` {}

extension `Amazon.SQS.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let request = Amazon.SQS.API.Request.SendMessage(queueUrl: "https://queue", messageBody: "hello", delaySeconds: 5)
        let call: Amazon.SQS.API.Call = .sendMessage(request)
        let sent = try Amazon.SQS.API.router.request(for: call).content
        let sqs = Amazon.SQS.API(sending: { (asked: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
            guard asked.content == sent else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: #"{"MessageId":"m"}"#.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Amazon.SQS.API.Laws.reads(call))
        #expect(try await sqs.sendMessage(request).messageId == "m")
    }
}
