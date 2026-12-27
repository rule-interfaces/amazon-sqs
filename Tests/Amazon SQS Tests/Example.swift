import Byte
import JSON

struct Example: Sendable, CustomStringConvertible {
    let operation: String
    let input: String
    let output: String?

    var description: String { operation }
}

extension Example {
    static let queue = #""QueueUrl":"https://sqs.eu-west-1.amazonaws.com/123456789012/orders""#
    static let arn = "arn:aws:sqs:eu-west-1:123456789012:orders"
    static let attribute =
        #"{"DataType":"String","StringValue":"a","BinaryValue":"Zm8=","StringListValues":["b"],"BinaryListValues":["Zm8="]}"#
    static let failed = #""Failed":[{"Id":"2","SenderFault":true,"Code":"ReceiptHandleIsInvalid","Message":"No."}]"#

    static func row(_ operation: String, _ input: String, _ output: String? = nil) -> Self {
        Self(operation: operation, input: "{\(input)}", output: output.map { "{\($0)}" })
    }

    static let all: [Self] = [
        row("AddPermission", #"\#(queue),"Label":"send","AWSAccountIds":["123456789012"],"Actions":["SendMessage"]"#),
        row("CancelMessageMoveTask", #""TaskHandle":"task""#, #""ApproximateNumberOfMessagesMoved":7"#),
        row("ChangeMessageVisibility", #"\#(queue),"ReceiptHandle":"receipt","VisibilityTimeout":30"#),
        row(
            "ChangeMessageVisibilityBatch",
            #"\#(queue),"Entries":[{"Id":"1","ReceiptHandle":"receipt","VisibilityTimeout":30}]"#,
            #""Successful":[{"Id":"1"}],\#(failed)"#
        ),
        row(
            "CreateQueue",
            #""QueueName":"orders","Attributes":{"DelaySeconds":"5"},"tags":{"team":"shop"}"#,
            queue
        ),
        row("DeleteMessage", #"\#(queue),"ReceiptHandle":"receipt""#),
        row(
            "DeleteMessageBatch",
            #"\#(queue),"Entries":[{"Id":"1","ReceiptHandle":"receipt"}]"#,
            #""Successful":[{"Id":"1"}],\#(failed)"#
        ),
        row("DeleteQueue", queue),
        row("GetQueueAttributes", #"\#(queue),"AttributeNames":["All","QueueArn"]"#, #""Attributes":{"QueueArn":"\#(arn)"}"#),
        row("GetQueueUrl", #""QueueName":"orders","QueueOwnerAWSAccountId":"123456789012""#, queue),
        row(
            "ListDeadLetterSourceQueues",
            #"\#(queue),"NextToken":"a","MaxResults":10"#,
            #""queueUrls":["https://sqs.eu-west-1.amazonaws.com/123456789012/orders"],"NextToken":"b""#
        ),
        row(
            "ListMessageMoveTasks",
            #""SourceArn":"\#(arn)","MaxResults":1"#,
            #""Results":[{"TaskHandle":"task","Status":"RUNNING","SourceArn":"\#(arn)","DestinationArn":"\#(arn)","MaxNumberOfMessagesPerSecond":5,"ApproximateNumberOfMessagesMoved":1,"ApproximateNumberOfMessagesToMove":2,"FailureReason":"none","StartedTimestamp":1798333182000}]"#
        ),
        row("ListQueueTags", queue, #""Tags":{"team":"shop"}"#),
        row(
            "ListQueues",
            #""QueueNamePrefix":"ord","NextToken":"a","MaxResults":10"#,
            #""QueueUrls":["https://sqs.eu-west-1.amazonaws.com/123456789012/orders"],"NextToken":"b""#
        ),
        row("PurgeQueue", queue),
        row(
            "ReceiveMessage",
            #"\#(queue),"AttributeNames":["All"],"MessageSystemAttributeNames":["SentTimestamp","AWSTraceHeader"],"MessageAttributeNames":["kind"],"MaxNumberOfMessages":10,"VisibilityTimeout":30,"WaitTimeSeconds":20,"ReceiveRequestAttemptId":"attempt""#,
            #""Messages":[{"MessageId":"m","ReceiptHandle":"receipt","MD5OfBody":"abc","Body":"hello","Attributes":{"SentTimestamp":"1"},"MD5OfMessageAttributes":"def","MessageAttributes":{"kind":\#(attribute)}}]"#
        ),
        row("RemovePermission", #"\#(queue),"Label":"send""#),
        row(
            "SendMessage",
            #"\#(queue),"MessageBody":"hello","DelaySeconds":5,"MessageAttributes":{"kind":\#(attribute)},"MessageSystemAttributes":{"AWSTraceHeader":\#(attribute)},"MessageDeduplicationId":"d","MessageGroupId":"g""#,
            #""MD5OfMessageBody":"abc","MD5OfMessageAttributes":"def","MD5OfMessageSystemAttributes":"ghi","MessageId":"m","SequenceNumber":"1""#
        ),
        row(
            "SendMessageBatch",
            #"\#(queue),"Entries":[{"Id":"1","MessageBody":"hello","DelaySeconds":5,"MessageAttributes":{"kind":\#(attribute)},"MessageSystemAttributes":{"AWSTraceHeader":\#(attribute)},"MessageDeduplicationId":"d","MessageGroupId":"g"}]"#,
            #""Successful":[{"Id":"1","MessageId":"m","MD5OfMessageBody":"abc","MD5OfMessageAttributes":"def","MD5OfMessageSystemAttributes":"ghi","SequenceNumber":"1"}],\#(failed)"#
        ),
        row("SetQueueAttributes", #"\#(queue),"Attributes":{"VisibilityTimeout":"60"}"#),
        row(
            "StartMessageMoveTask",
            #""SourceArn":"\#(arn)","DestinationArn":"\#(arn)","MaxNumberOfMessagesPerSecond":5"#,
            #""TaskHandle":"task""#
        ),
        row("TagQueue", #"\#(queue),"Tags":{"team":"shop"}"#),
        row("UntagQueue", #"\#(queue),"TagKeys":["team"]"#),
    ]

    static func flat(_ json: JSON, at path: String = "") -> [String] {
        if let object = json.object { return ["\(path){}"] + object.flatMap { flat($0.value, at: "\(path).\($0.key)") } }
        if let array = json.array { return ["\(path)[]"] + array.enumerated().flatMap { flat($0.element, at: "\(path)[\($0.offset)]") } }
        return ["\(path)=" + (json.value.string.map { "\"\($0)\"" } ?? "\(json.value)")]
    }

    static func members(_ content: [Byte]?) throws -> [String] {
        let content = content ?? []
        return flat(try JSON.coder.parse(content.span)).sorted()
    }
}
