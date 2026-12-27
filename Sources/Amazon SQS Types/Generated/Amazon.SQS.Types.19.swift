import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SQS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartMessageMoveTaskResult: Hashable, Sendable, JSON.Coded {
        @Named("TaskHandle")
        public var taskHandle: String?

        public init(taskHandle: String? = nil) {
            self.taskHandle = taskHandle
        }
    }
}
