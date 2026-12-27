import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SQS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListQueueTagsResult: Hashable, Sendable, JSON.Coded {
        @Named("Tags")
        public var tags: [String: String]?

        public init(tags: [String: String]? = nil) {
            self.tags = tags
        }
    }
}
