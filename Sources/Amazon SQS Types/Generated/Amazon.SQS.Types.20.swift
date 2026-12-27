import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SQS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangeMessageVisibilityBatchResultEntry: Hashable, Sendable, JSON.Coded {
        @Named("Id")
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
