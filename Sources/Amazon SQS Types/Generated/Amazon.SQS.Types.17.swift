import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SQS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendMessageBatchRequestEntry: Hashable, Sendable, JSON.Coded {
        @Named("Id")
        public var id: String
        @Named("MessageBody")
        public var messageBody: String
        @Named("DelaySeconds")
        public var delaySeconds: Int32?
        @Named("MessageAttributes")
        public var messageAttributes: [String: Amazon.SQS.MessageAttributeValue]?
        @Named("MessageSystemAttributes")
        public var messageSystemAttributes: [String: Amazon.SQS.MessageSystemAttributeValue]?
        @Named("MessageDeduplicationId")
        public var messageDeduplicationId: String?
        @Named("MessageGroupId")
        public var messageGroupId: String?

        public init(
            id: String,
            messageBody: String,
            delaySeconds: Int32? = nil,
            messageAttributes: [String: Amazon.SQS.MessageAttributeValue]? = nil,
            messageSystemAttributes: [String: Amazon.SQS.MessageSystemAttributeValue]? = nil,
            messageDeduplicationId: String? = nil,
            messageGroupId: String? = nil
        ) {
            self.id = id
            self.messageBody = messageBody
            self.delaySeconds = delaySeconds
            self.messageAttributes = messageAttributes
            self.messageSystemAttributes = messageSystemAttributes
            self.messageDeduplicationId = messageDeduplicationId
            self.messageGroupId = messageGroupId
        }
    }
}
