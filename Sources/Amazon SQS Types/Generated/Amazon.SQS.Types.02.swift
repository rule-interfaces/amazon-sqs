import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SQS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangeMessageVisibilityBatchRequestEntry: Hashable, Sendable, JSON.Coded {
        @Named("Id")
        public var id: String
        @Named("ReceiptHandle")
        public var receiptHandle: String
        @Named("VisibilityTimeout")
        public var visibilityTimeout: Int32?

        public init(id: String, receiptHandle: String, visibilityTimeout: Int32? = nil) {
            self.id = id
            self.receiptHandle = receiptHandle
            self.visibilityTimeout = visibilityTimeout
        }
    }
}
