import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SQS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceiveMessageResult: Hashable, Sendable, JSON.Coded {
        @Named("Messages")
        public var messages: [Amazon.SQS.Message]?

        public init(messages: [Amazon.SQS.Message]? = nil) {
            self.messages = messages
        }
    }
}
