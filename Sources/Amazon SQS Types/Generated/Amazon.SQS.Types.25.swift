import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SQS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendMessageBatchResultEntry: Hashable, Sendable, JSON.Coded {
        @Named("Id")
        public var id: String
        @Named("MessageId")
        public var messageId: String
        @Named("MD5OfMessageBody")
        public var md5OfMessageBody: String
        @Named("MD5OfMessageAttributes")
        public var md5OfMessageAttributes: String?
        @Named("MD5OfMessageSystemAttributes")
        public var md5OfMessageSystemAttributes: String?
        @Named("SequenceNumber")
        public var sequenceNumber: String?

        public init(id: String, messageId: String, md5OfMessageBody: String, md5OfMessageAttributes: String? = nil, md5OfMessageSystemAttributes: String? = nil, sequenceNumber: String? = nil) {
            self.id = id
            self.messageId = messageId
            self.md5OfMessageBody = md5OfMessageBody
            self.md5OfMessageAttributes = md5OfMessageAttributes
            self.md5OfMessageSystemAttributes = md5OfMessageSystemAttributes
            self.sequenceNumber = sequenceNumber
        }
    }
}
