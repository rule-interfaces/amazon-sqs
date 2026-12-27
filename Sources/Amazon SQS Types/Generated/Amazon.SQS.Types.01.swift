import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SQS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelMessageMoveTaskResult: Hashable, Sendable, JSON.Coded {
        @Named("ApproximateNumberOfMessagesMoved")
        public var approximateNumberOfMessagesMoved: Int64?

        public init(approximateNumberOfMessagesMoved: Int64? = nil) {
            self.approximateNumberOfMessagesMoved = approximateNumberOfMessagesMoved
        }
    }
}
