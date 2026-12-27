import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SQS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQueueAttributesResult: Hashable, Sendable, JSON.Coded {
        @Named("Attributes")
        public var attributes: [String: String]?

        public init(attributes: [String: String]? = nil) {
            self.attributes = attributes
        }
    }
}
