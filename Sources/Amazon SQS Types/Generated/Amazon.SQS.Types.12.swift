import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SQS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListQueuesResult: Hashable, Sendable, JSON.Coded {
        @Named("QueueUrls")
        public var queueUrls: [String]?
        @Named("NextToken")
        public var nextToken: String?

        public init(queueUrls: [String]? = nil, nextToken: String? = nil) {
            self.queueUrls = queueUrls
            self.nextToken = nextToken
        }
    }
}
