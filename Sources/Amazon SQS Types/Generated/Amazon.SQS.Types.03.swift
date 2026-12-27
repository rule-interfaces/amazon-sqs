import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SQS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangeMessageVisibilityBatchResult: Hashable, Sendable, JSON.Coded {
        @Named("Successful")
        public var successful: [Amazon.SQS.ChangeMessageVisibilityBatchResultEntry]
        @Named("Failed")
        public var failed: [Amazon.SQS.BatchResultErrorEntry]

        public init(successful: [Amazon.SQS.ChangeMessageVisibilityBatchResultEntry], failed: [Amazon.SQS.BatchResultErrorEntry]) {
            self.successful = successful
            self.failed = failed
        }
    }
}
