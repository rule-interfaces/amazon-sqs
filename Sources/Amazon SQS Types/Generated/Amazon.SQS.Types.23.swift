import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SQS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListMessageMoveTasksResultEntry: Hashable, Sendable, JSON.Coded {
        @Named("TaskHandle")
        public var taskHandle: String?
        @Named("Status")
        public var status: String?
        @Named("SourceArn")
        public var sourceArn: String?
        @Named("DestinationArn")
        public var destinationArn: String?
        @Named("MaxNumberOfMessagesPerSecond")
        public var maxNumberOfMessagesPerSecond: Int32?
        @Named("ApproximateNumberOfMessagesMoved")
        public var approximateNumberOfMessagesMoved: Int64?
        @Named("ApproximateNumberOfMessagesToMove")
        public var approximateNumberOfMessagesToMove: Int64?
        @Named("FailureReason")
        public var failureReason: String?
        @Named("StartedTimestamp")
        public var startedTimestamp: Int64?

        public init(
            taskHandle: String? = nil,
            status: String? = nil,
            sourceArn: String? = nil,
            destinationArn: String? = nil,
            maxNumberOfMessagesPerSecond: Int32? = nil,
            approximateNumberOfMessagesMoved: Int64? = nil,
            approximateNumberOfMessagesToMove: Int64? = nil,
            failureReason: String? = nil,
            startedTimestamp: Int64? = nil
        ) {
            self.taskHandle = taskHandle
            self.status = status
            self.sourceArn = sourceArn
            self.destinationArn = destinationArn
            self.maxNumberOfMessagesPerSecond = maxNumberOfMessagesPerSecond
            self.approximateNumberOfMessagesMoved = approximateNumberOfMessagesMoved
            self.approximateNumberOfMessagesToMove = approximateNumberOfMessagesToMove
            self.failureReason = failureReason
            self.startedTimestamp = startedTimestamp
        }
    }
}
