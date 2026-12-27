import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SQS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateQueueResult: Hashable, Sendable, JSON.Coded {
        @Named("QueueUrl")
        public var queueUrl: String?

        public init(queueUrl: String? = nil) {
            self.queueUrl = queueUrl
        }
    }
}
