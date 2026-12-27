import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SQS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteMessageBatchRequestEntry: Hashable, Sendable, JSON.Coded {
        @Named("Id")
        public var id: String
        @Named("ReceiptHandle")
        public var receiptHandle: String

        public init(id: String, receiptHandle: String) {
            self.id = id
            self.receiptHandle = receiptHandle
        }
    }
}
