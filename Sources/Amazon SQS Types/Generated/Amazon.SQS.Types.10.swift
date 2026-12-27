import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SQS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListMessageMoveTasksResult: Hashable, Sendable, JSON.Coded {
        @Named("Results")
        public var results: [Amazon.SQS.ListMessageMoveTasksResultEntry]?

        public init(results: [Amazon.SQS.ListMessageMoveTasksResultEntry]? = nil) {
            self.results = results
        }
    }
}
