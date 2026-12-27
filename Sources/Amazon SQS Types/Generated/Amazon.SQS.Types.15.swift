import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Amazon.SQS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageSystemAttributeValue: Hashable, Sendable, JSON.Coded {
        @Named("DataType")
        public var dataType: String
        @Named("StringValue")
        public var stringValue: String?
        @Named("BinaryValue")
        public var binaryValue: IETF.RFC.`4648`.Base64.Bytes?
        @Named("StringListValues")
        public var stringListValues: [String]?
        @Named("BinaryListValues")
        public var binaryListValues: [IETF.RFC.`4648`.Base64.Bytes]?

        public init(
            dataType: String,
            stringValue: String? = nil,
            binaryValue: IETF.RFC.`4648`.Base64.Bytes? = nil,
            stringListValues: [String]? = nil,
            binaryListValues: [IETF.RFC.`4648`.Base64.Bytes]? = nil
        ) {
            self.dataType = dataType
            self.stringValue = stringValue
            self.binaryValue = binaryValue
            self.stringListValues = stringListValues
            self.binaryListValues = binaryListValues
        }
    }
}
