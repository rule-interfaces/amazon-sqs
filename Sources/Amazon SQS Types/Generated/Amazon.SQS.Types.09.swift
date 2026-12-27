import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SQS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDeadLetterSourceQueuesResult: Hashable, Sendable, JSON.Coded {
        @Named("queueUrls")
        public var queueUrls: [String]
        @Named("NextToken")
        public var nextToken: String?

        public init(queueUrls: [String], nextToken: String? = nil) {
            self.queueUrls = queueUrls
            self.nextToken = nextToken
        }
    }
}
