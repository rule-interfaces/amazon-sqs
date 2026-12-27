import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SQS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchResultErrorEntry: Hashable, Sendable, JSON.Coded {
        @Named("Id")
        public var id: String
        @Named("SenderFault")
        public var senderFault: Bool
        @Named("Code")
        public var code: String
        @Named("Message")
        public var message: String?

        public init(id: String, senderFault: Bool, code: String, message: String? = nil) {
            self.id = id
            self.senderFault = senderFault
            self.code = code
            self.message = message
        }
    }
}
