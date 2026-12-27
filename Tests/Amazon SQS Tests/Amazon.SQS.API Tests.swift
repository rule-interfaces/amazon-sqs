import Amazon_SQS
import Amazon_SQS_Test_Support
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Synchronization
import Testing

@Suite struct `Amazon.SQS.API Tests` {}

extension `Amazon.SQS.API Tests` {
    @Test(arguments: Example.all)
    func `each operation's request and reply are read and written as the model states them`(example: Example) async throws {
        // SAFETY: a Mutex, not an actor: it guards one short write and one read of these bytes, none across an await; no atomic holds them.
        let sent = Mutex<[Byte]>([])
        let answered = bytes(example.output ?? "")
        let sqs = Amazon.SQS.API(sending: { (request: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
            sent.withLock { $0 = request.content ?? [] }
            return HTTP.Router.Response(status: .ok, headers: [], content: answered)
        })
        var asked = try Amazon.SQS.API.router.request(for: .purgeQueue(.init(queueUrl: "")))
        let target = HTTP.Field.Name(unchecked: "X-Amz-Target")
        asked.headers.remove(target)
        asked.headers.append(HTTP.Field(name: target, value: .init(unchecked: "AmazonSQS.\(example.operation)")))
        asked.content = bytes(example.input)

        let answer = await HTTP.answer(asked, with: sqs)

        #expect(try Example.members(sent.withLock { $0 }) == Example.members(bytes(example.input)))
        #expect(answer.status == (example.output == nil ? .noContent : .ok))
        if let output = example.output { #expect(try Example.members(answer.content) == Example.members(bytes(output))) }
    }

    @Test
    func `there is one example of each operation`() {
        #expect(Set(Example.all.map(\.operation)).count == 23)
        #expect(Example.all.count == 23)
    }

    @Test
    func `each address of a region is the one the model's rules give`() {
        #expect(Amazon.SQS.origin(region: "eu-west-1") == "https://sqs.eu-west-1.amazonaws.com")
        #expect(Amazon.SQS.dualStackOrigin(region: "eu-west-1") == "https://sqs.eu-west-1.api.aws")
        #expect(Amazon.SQS.fipsOrigin(region: "us-east-1") == "https://sqs-fips.us-east-1.amazonaws.com")
        #expect(Amazon.SQS.fipsDualStackOrigin(region: "us-east-1") == "https://sqs-fips.us-east-1.api.aws")
    }
}
