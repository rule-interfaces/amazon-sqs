import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SQS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Message: Hashable, Sendable, JSON.Coded {
        @Named("MessageId")
        public var messageId: String?
        @Named("ReceiptHandle")
        public var receiptHandle: String?
        @Named("MD5OfBody")
        public var md5OfBody: String?
        @Named("Body")
        public var body: String?
        @Named("Attributes")
        public var attributes: [String: String]?
        @Named("MD5OfMessageAttributes")
        public var md5OfMessageAttributes: String?
        @Named("MessageAttributes")
        public var messageAttributes: [String: Amazon.SQS.MessageAttributeValue]?

        public init(
            messageId: String? = nil,
            receiptHandle: String? = nil,
            md5OfBody: String? = nil,
            body: String? = nil,
            attributes: [String: String]? = nil,
            md5OfMessageAttributes: String? = nil,
            messageAttributes: [String: Amazon.SQS.MessageAttributeValue]? = nil
        ) {
            self.messageId = messageId
            self.receiptHandle = receiptHandle
            self.md5OfBody = md5OfBody
            self.body = body
            self.attributes = attributes
            self.md5OfMessageAttributes = md5OfMessageAttributes
            self.messageAttributes = messageAttributes
        }
    }
}
