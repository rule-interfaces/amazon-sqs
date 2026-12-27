public import Amazon_SQS_Types
import Coder_Macros
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSQSContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            func addPermission(_ request: AmazonSQSContracts.API.Request.AddPermission) async throws(Amazon.SQS.Failure)
            func cancelMessageMoveTask(_ request: AmazonSQSContracts.API.Request.CancelMessageMoveTask) async throws(Amazon.SQS.Failure) -> Amazon.SQS.CancelMessageMoveTaskResult
            func changeMessageVisibility(_ request: AmazonSQSContracts.API.Request.ChangeMessageVisibility) async throws(Amazon.SQS.Failure)
            func changeMessageVisibilityBatch(_ request: AmazonSQSContracts.API.Request.ChangeMessageVisibilityBatch) async throws(Amazon.SQS.Failure) -> Amazon.SQS.ChangeMessageVisibilityBatchResult
            func createQueue(_ request: AmazonSQSContracts.API.Request.CreateQueue) async throws(Amazon.SQS.Failure) -> Amazon.SQS.CreateQueueResult
            func deleteMessage(_ request: AmazonSQSContracts.API.Request.DeleteMessage) async throws(Amazon.SQS.Failure)
            func deleteMessageBatch(_ request: AmazonSQSContracts.API.Request.DeleteMessageBatch) async throws(Amazon.SQS.Failure) -> Amazon.SQS.DeleteMessageBatchResult
            func deleteQueue(_ request: AmazonSQSContracts.API.Request.DeleteQueue) async throws(Amazon.SQS.Failure)
            func getQueueAttributes(_ request: AmazonSQSContracts.API.Request.GetQueueAttributes) async throws(Amazon.SQS.Failure) -> Amazon.SQS.GetQueueAttributesResult
            func getQueueUrl(_ request: AmazonSQSContracts.API.Request.GetQueueUrl) async throws(Amazon.SQS.Failure) -> Amazon.SQS.GetQueueUrlResult
            func listDeadLetterSourceQueues(_ request: AmazonSQSContracts.API.Request.ListDeadLetterSourceQueues) async throws(Amazon.SQS.Failure) -> Amazon.SQS.ListDeadLetterSourceQueuesResult
            func listMessageMoveTasks(_ request: AmazonSQSContracts.API.Request.ListMessageMoveTasks) async throws(Amazon.SQS.Failure) -> Amazon.SQS.ListMessageMoveTasksResult
            func listQueueTags(_ request: AmazonSQSContracts.API.Request.ListQueueTags) async throws(Amazon.SQS.Failure) -> Amazon.SQS.ListQueueTagsResult
            func listQueues(_ request: AmazonSQSContracts.API.Request.ListQueues) async throws(Amazon.SQS.Failure) -> Amazon.SQS.ListQueuesResult
            func purgeQueue(_ request: AmazonSQSContracts.API.Request.PurgeQueue) async throws(Amazon.SQS.Failure)
            func receiveMessage(_ request: AmazonSQSContracts.API.Request.ReceiveMessage) async throws(Amazon.SQS.Failure) -> Amazon.SQS.ReceiveMessageResult
            func removePermission(_ request: AmazonSQSContracts.API.Request.RemovePermission) async throws(Amazon.SQS.Failure)
            func sendMessage(_ request: AmazonSQSContracts.API.Request.SendMessage) async throws(Amazon.SQS.Failure) -> Amazon.SQS.SendMessageResult
            func sendMessageBatch(_ request: AmazonSQSContracts.API.Request.SendMessageBatch) async throws(Amazon.SQS.Failure) -> Amazon.SQS.SendMessageBatchResult
            func setQueueAttributes(_ request: AmazonSQSContracts.API.Request.SetQueueAttributes) async throws(Amazon.SQS.Failure)
            func startMessageMoveTask(_ request: AmazonSQSContracts.API.Request.StartMessageMoveTask) async throws(Amazon.SQS.Failure) -> Amazon.SQS.StartMessageMoveTaskResult
            func tagQueue(_ request: AmazonSQSContracts.API.Request.TagQueue) async throws(Amazon.SQS.Failure)
            func untagQueue(_ request: AmazonSQSContracts.API.Request.UntagQueue) async throws(Amazon.SQS.Failure)
        }
    }
}

extension AmazonSQSContracts.API: HTTP.Interface {}

extension AmazonSQSContracts.API.AddPermission: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSQS.AddPermission"))
        HTTP.Body.json(AmazonSQSContracts.API.Request.AddPermission.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonSQSContracts.API.CancelMessageMoveTask: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSQS.CancelMessageMoveTask"))
        HTTP.Body.json(AmazonSQSContracts.API.Request.CancelMessageMoveTask.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonSQSContracts.API.ChangeMessageVisibility: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSQS.ChangeMessageVisibility"))
        HTTP.Body.json(AmazonSQSContracts.API.Request.ChangeMessageVisibility.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonSQSContracts.API.ChangeMessageVisibilityBatch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSQS.ChangeMessageVisibilityBatch"))
        HTTP.Body.json(AmazonSQSContracts.API.Request.ChangeMessageVisibilityBatch.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonSQSContracts.API.CreateQueue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSQS.CreateQueue"))
        HTTP.Body.json(AmazonSQSContracts.API.Request.CreateQueue.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonSQSContracts.API.DeleteMessage: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSQS.DeleteMessage"))
        HTTP.Body.json(AmazonSQSContracts.API.Request.DeleteMessage.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonSQSContracts.API.DeleteMessageBatch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSQS.DeleteMessageBatch"))
        HTTP.Body.json(AmazonSQSContracts.API.Request.DeleteMessageBatch.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonSQSContracts.API.DeleteQueue: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSQS.DeleteQueue"))
        HTTP.Body.json(AmazonSQSContracts.API.Request.DeleteQueue.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonSQSContracts.API.GetQueueAttributes: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSQS.GetQueueAttributes"))
        HTTP.Body.json(AmazonSQSContracts.API.Request.GetQueueAttributes.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonSQSContracts.API.GetQueueUrl: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSQS.GetQueueUrl"))
        HTTP.Body.json(AmazonSQSContracts.API.Request.GetQueueUrl.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonSQSContracts.API.ListDeadLetterSourceQueues: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSQS.ListDeadLetterSourceQueues"))
        HTTP.Body.json(AmazonSQSContracts.API.Request.ListDeadLetterSourceQueues.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonSQSContracts.API.ListMessageMoveTasks: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSQS.ListMessageMoveTasks"))
        HTTP.Body.json(AmazonSQSContracts.API.Request.ListMessageMoveTasks.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonSQSContracts.API.ListQueueTags: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSQS.ListQueueTags"))
        HTTP.Body.json(AmazonSQSContracts.API.Request.ListQueueTags.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonSQSContracts.API.ListQueues: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSQS.ListQueues"))
        HTTP.Body.json(AmazonSQSContracts.API.Request.ListQueues.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonSQSContracts.API.PurgeQueue: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSQS.PurgeQueue"))
        HTTP.Body.json(AmazonSQSContracts.API.Request.PurgeQueue.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonSQSContracts.API.ReceiveMessage: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSQS.ReceiveMessage"))
        HTTP.Body.json(AmazonSQSContracts.API.Request.ReceiveMessage.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonSQSContracts.API.RemovePermission: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSQS.RemovePermission"))
        HTTP.Body.json(AmazonSQSContracts.API.Request.RemovePermission.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonSQSContracts.API.SendMessage: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSQS.SendMessage"))
        HTTP.Body.json(AmazonSQSContracts.API.Request.SendMessage.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonSQSContracts.API.SendMessageBatch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSQS.SendMessageBatch"))
        HTTP.Body.json(AmazonSQSContracts.API.Request.SendMessageBatch.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonSQSContracts.API.SetQueueAttributes: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSQS.SetQueueAttributes"))
        HTTP.Body.json(AmazonSQSContracts.API.Request.SetQueueAttributes.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonSQSContracts.API.StartMessageMoveTask: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSQS.StartMessageMoveTask"))
        HTTP.Body.json(AmazonSQSContracts.API.Request.StartMessageMoveTask.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonSQSContracts.API.TagQueue: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSQS.TagQueue"))
        HTTP.Body.json(AmazonSQSContracts.API.Request.TagQueue.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonSQSContracts.API.UntagQueue: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSQS.UntagQueue"))
        HTTP.Body.json(AmazonSQSContracts.API.Request.UntagQueue.self, type: "application", subtype: "x-amz-json-1.0")
    }
}

extension AmazonSQSContracts.API {
    public enum Request {}
}

extension AmazonSQSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddPermission: Hashable, Sendable, JSON.Coded {
        @Named("QueueUrl")
        public var queueUrl: String
        @Named("Label")
        public var label: String
        @Named("AWSAccountIds")
        public var awsAccountIds: [String]
        @Named("Actions")
        public var actions: [String]

        public init(queueUrl: String, label: String, awsAccountIds: [String], actions: [String]) {
            self.queueUrl = queueUrl
            self.label = label
            self.awsAccountIds = awsAccountIds
            self.actions = actions
        }
    }
}

extension AmazonSQSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelMessageMoveTask: Hashable, Sendable, JSON.Coded {
        @Named("TaskHandle")
        public var taskHandle: String

        public init(taskHandle: String) {
            self.taskHandle = taskHandle
        }
    }
}

extension AmazonSQSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangeMessageVisibility: Hashable, Sendable, JSON.Coded {
        @Named("QueueUrl")
        public var queueUrl: String
        @Named("ReceiptHandle")
        public var receiptHandle: String
        @Named("VisibilityTimeout")
        public var visibilityTimeout: Int32

        public init(queueUrl: String, receiptHandle: String, visibilityTimeout: Int32) {
            self.queueUrl = queueUrl
            self.receiptHandle = receiptHandle
            self.visibilityTimeout = visibilityTimeout
        }
    }
}

extension AmazonSQSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangeMessageVisibilityBatch: Hashable, Sendable, JSON.Coded {
        @Named("QueueUrl")
        public var queueUrl: String
        @Named("Entries")
        public var entries: [Amazon.SQS.ChangeMessageVisibilityBatchRequestEntry]

        public init(queueUrl: String, entries: [Amazon.SQS.ChangeMessageVisibilityBatchRequestEntry]) {
            self.queueUrl = queueUrl
            self.entries = entries
        }
    }
}

extension AmazonSQSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateQueue: Hashable, Sendable, JSON.Coded {
        @Named("QueueName")
        public var queueName: String
        @Named("Attributes")
        public var attributes: [String: String]?
        public var tags: [String: String]?

        public init(queueName: String, attributes: [String: String]? = nil, tags: [String: String]? = nil) {
            self.queueName = queueName
            self.attributes = attributes
            self.tags = tags
        }
    }
}

extension AmazonSQSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteMessage: Hashable, Sendable, JSON.Coded {
        @Named("QueueUrl")
        public var queueUrl: String
        @Named("ReceiptHandle")
        public var receiptHandle: String

        public init(queueUrl: String, receiptHandle: String) {
            self.queueUrl = queueUrl
            self.receiptHandle = receiptHandle
        }
    }
}

extension AmazonSQSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteMessageBatch: Hashable, Sendable, JSON.Coded {
        @Named("QueueUrl")
        public var queueUrl: String
        @Named("Entries")
        public var entries: [Amazon.SQS.DeleteMessageBatchRequestEntry]

        public init(queueUrl: String, entries: [Amazon.SQS.DeleteMessageBatchRequestEntry]) {
            self.queueUrl = queueUrl
            self.entries = entries
        }
    }
}

extension AmazonSQSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteQueue: Hashable, Sendable, JSON.Coded {
        @Named("QueueUrl")
        public var queueUrl: String

        public init(queueUrl: String) {
            self.queueUrl = queueUrl
        }
    }
}

extension AmazonSQSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQueueAttributes: Hashable, Sendable, JSON.Coded {
        @Named("QueueUrl")
        public var queueUrl: String
        @Named("AttributeNames")
        public var attributeNames: [AmazonSQSContracts.API.Request.GetQueueAttributes.AttributeNames]?

        public init(queueUrl: String, attributeNames: [AmazonSQSContracts.API.Request.GetQueueAttributes.AttributeNames]? = nil) {
            self.queueUrl = queueUrl
            self.attributeNames = attributeNames
        }
    }
}

extension AmazonSQSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQueueUrl: Hashable, Sendable, JSON.Coded {
        @Named("QueueName")
        public var queueName: String
        @Named("QueueOwnerAWSAccountId")
        public var queueOwnerAwsAccountId: String?

        public init(queueName: String, queueOwnerAwsAccountId: String? = nil) {
            self.queueName = queueName
            self.queueOwnerAwsAccountId = queueOwnerAwsAccountId
        }
    }
}

extension AmazonSQSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDeadLetterSourceQueues: Hashable, Sendable, JSON.Coded {
        @Named("QueueUrl")
        public var queueUrl: String
        @Named("NextToken")
        public var nextToken: String?
        @Named("MaxResults")
        public var maxResults: Int32?

        public init(queueUrl: String, nextToken: String? = nil, maxResults: Int32? = nil) {
            self.queueUrl = queueUrl
            self.nextToken = nextToken
            self.maxResults = maxResults
        }
    }
}

extension AmazonSQSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListMessageMoveTasks: Hashable, Sendable, JSON.Coded {
        @Named("SourceArn")
        public var sourceArn: String
        @Named("MaxResults")
        public var maxResults: Int32?

        public init(sourceArn: String, maxResults: Int32? = nil) {
            self.sourceArn = sourceArn
            self.maxResults = maxResults
        }
    }
}

extension AmazonSQSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListQueueTags: Hashable, Sendable, JSON.Coded {
        @Named("QueueUrl")
        public var queueUrl: String

        public init(queueUrl: String) {
            self.queueUrl = queueUrl
        }
    }
}

extension AmazonSQSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListQueues: Hashable, Sendable, JSON.Coded {
        @Named("QueueNamePrefix")
        public var queueNamePrefix: String?
        @Named("NextToken")
        public var nextToken: String?
        @Named("MaxResults")
        public var maxResults: Int32?

        public init(queueNamePrefix: String? = nil, nextToken: String? = nil, maxResults: Int32? = nil) {
            self.queueNamePrefix = queueNamePrefix
            self.nextToken = nextToken
            self.maxResults = maxResults
        }
    }
}

extension AmazonSQSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PurgeQueue: Hashable, Sendable, JSON.Coded {
        @Named("QueueUrl")
        public var queueUrl: String

        public init(queueUrl: String) {
            self.queueUrl = queueUrl
        }
    }
}

extension AmazonSQSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceiveMessage: Hashable, Sendable, JSON.Coded {
        @Named("QueueUrl")
        public var queueUrl: String
        @Named("AttributeNames")
        public var attributeNames: [AmazonSQSContracts.API.Request.ReceiveMessage.AttributeNames]?
        @Named("MessageSystemAttributeNames")
        public var messageSystemAttributeNames: [AmazonSQSContracts.API.Request.ReceiveMessage.MessageSystemAttributeNames]?
        @Named("MessageAttributeNames")
        public var messageAttributeNames: [String]?
        @Named("MaxNumberOfMessages")
        public var maxNumberOfMessages: Int32?
        @Named("VisibilityTimeout")
        public var visibilityTimeout: Int32?
        @Named("WaitTimeSeconds")
        public var waitTimeSeconds: Int32?
        @Named("ReceiveRequestAttemptId")
        public var receiveRequestAttemptId: String?

        public init(
            queueUrl: String,
            attributeNames: [AmazonSQSContracts.API.Request.ReceiveMessage.AttributeNames]? = nil,
            messageSystemAttributeNames: [AmazonSQSContracts.API.Request.ReceiveMessage.MessageSystemAttributeNames]? = nil,
            messageAttributeNames: [String]? = nil,
            maxNumberOfMessages: Int32? = nil,
            visibilityTimeout: Int32? = nil,
            waitTimeSeconds: Int32? = nil,
            receiveRequestAttemptId: String? = nil
        ) {
            self.queueUrl = queueUrl
            self.attributeNames = attributeNames
            self.messageSystemAttributeNames = messageSystemAttributeNames
            self.messageAttributeNames = messageAttributeNames
            self.maxNumberOfMessages = maxNumberOfMessages
            self.visibilityTimeout = visibilityTimeout
            self.waitTimeSeconds = waitTimeSeconds
            self.receiveRequestAttemptId = receiveRequestAttemptId
        }
    }
}

extension AmazonSQSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemovePermission: Hashable, Sendable, JSON.Coded {
        @Named("QueueUrl")
        public var queueUrl: String
        @Named("Label")
        public var label: String

        public init(queueUrl: String, label: String) {
            self.queueUrl = queueUrl
            self.label = label
        }
    }
}

extension AmazonSQSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendMessage: Hashable, Sendable, JSON.Coded {
        @Named("QueueUrl")
        public var queueUrl: String
        @Named("MessageBody")
        public var messageBody: String
        @Named("DelaySeconds")
        public var delaySeconds: Int32?
        @Named("MessageAttributes")
        public var messageAttributes: [String: Amazon.SQS.MessageAttributeValue]?
        @Named("MessageSystemAttributes")
        public var messageSystemAttributes: [String: Amazon.SQS.MessageSystemAttributeValue]?
        @Named("MessageDeduplicationId")
        public var messageDeduplicationId: String?
        @Named("MessageGroupId")
        public var messageGroupId: String?

        public init(
            queueUrl: String,
            messageBody: String,
            delaySeconds: Int32? = nil,
            messageAttributes: [String: Amazon.SQS.MessageAttributeValue]? = nil,
            messageSystemAttributes: [String: Amazon.SQS.MessageSystemAttributeValue]? = nil,
            messageDeduplicationId: String? = nil,
            messageGroupId: String? = nil
        ) {
            self.queueUrl = queueUrl
            self.messageBody = messageBody
            self.delaySeconds = delaySeconds
            self.messageAttributes = messageAttributes
            self.messageSystemAttributes = messageSystemAttributes
            self.messageDeduplicationId = messageDeduplicationId
            self.messageGroupId = messageGroupId
        }
    }
}

extension AmazonSQSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendMessageBatch: Hashable, Sendable, JSON.Coded {
        @Named("QueueUrl")
        public var queueUrl: String
        @Named("Entries")
        public var entries: [Amazon.SQS.SendMessageBatchRequestEntry]

        public init(queueUrl: String, entries: [Amazon.SQS.SendMessageBatchRequestEntry]) {
            self.queueUrl = queueUrl
            self.entries = entries
        }
    }
}

extension AmazonSQSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetQueueAttributes: Hashable, Sendable, JSON.Coded {
        @Named("QueueUrl")
        public var queueUrl: String
        @Named("Attributes")
        public var attributes: [String: String]

        public init(queueUrl: String, attributes: [String: String]) {
            self.queueUrl = queueUrl
            self.attributes = attributes
        }
    }
}

extension AmazonSQSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartMessageMoveTask: Hashable, Sendable, JSON.Coded {
        @Named("SourceArn")
        public var sourceArn: String
        @Named("DestinationArn")
        public var destinationArn: String?
        @Named("MaxNumberOfMessagesPerSecond")
        public var maxNumberOfMessagesPerSecond: Int32?

        public init(sourceArn: String, destinationArn: String? = nil, maxNumberOfMessagesPerSecond: Int32? = nil) {
            self.sourceArn = sourceArn
            self.destinationArn = destinationArn
            self.maxNumberOfMessagesPerSecond = maxNumberOfMessagesPerSecond
        }
    }
}

extension AmazonSQSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagQueue: Hashable, Sendable, JSON.Coded {
        @Named("QueueUrl")
        public var queueUrl: String
        @Named("Tags")
        public var tags: [String: String]

        public init(queueUrl: String, tags: [String: String]) {
            self.queueUrl = queueUrl
            self.tags = tags
        }
    }
}

extension AmazonSQSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UntagQueue: Hashable, Sendable, JSON.Coded {
        @Named("QueueUrl")
        public var queueUrl: String
        @Named("TagKeys")
        public var tagKeys: [String]

        public init(queueUrl: String, tagKeys: [String]) {
            self.queueUrl = queueUrl
            self.tagKeys = tagKeys
        }
    }
}

extension AmazonSQSContracts.API.Request.GetQueueAttributes.AttributeNames {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "All": .all
            case "Policy": .policy
            case "VisibilityTimeout": .visibilityTimeout
            case "MaximumMessageSize": .maximumMessageSize
            case "MessageRetentionPeriod": .messageRetentionPeriod
            case "ApproximateNumberOfMessages": .approximateNumberOfMessages
            case "ApproximateNumberOfMessagesNotVisible": .approximateNumberOfMessagesNotVisible
            case "CreatedTimestamp": .createdTimestamp
            case "LastModifiedTimestamp": .lastModifiedTimestamp
            case "QueueArn": .queueArn
            case "ApproximateNumberOfMessagesDelayed": .approximateNumberOfMessagesDelayed
            case "DelaySeconds": .delaySeconds
            case "ReceiveMessageWaitTimeSeconds": .receiveMessageWaitTimeSeconds
            case "RedrivePolicy": .redrivePolicy
            case "FifoQueue": .fifoQueue
            case "ContentBasedDeduplication": .contentBasedDeduplication
            case "KmsMasterKeyId": .kmsMasterKeyId
            case "KmsDataKeyReusePeriodSeconds": .kmsDataKeyReusePeriodSeconds
            case "DeduplicationScope": .deduplicationScope
            case "FifoThroughputLimit": .fifoThroughputLimit
            case "RedriveAllowPolicy": .redriveAllowPolicy
            case "SqsManagedSseEnabled": .sqsManagedSseEnabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "All"
        case .policy: "Policy"
        case .visibilityTimeout: "VisibilityTimeout"
        case .maximumMessageSize: "MaximumMessageSize"
        case .messageRetentionPeriod: "MessageRetentionPeriod"
        case .approximateNumberOfMessages: "ApproximateNumberOfMessages"
        case .approximateNumberOfMessagesNotVisible: "ApproximateNumberOfMessagesNotVisible"
        case .createdTimestamp: "CreatedTimestamp"
        case .lastModifiedTimestamp: "LastModifiedTimestamp"
        case .queueArn: "QueueArn"
        case .approximateNumberOfMessagesDelayed: "ApproximateNumberOfMessagesDelayed"
        case .delaySeconds: "DelaySeconds"
        case .receiveMessageWaitTimeSeconds: "ReceiveMessageWaitTimeSeconds"
        case .redrivePolicy: "RedrivePolicy"
        case .fifoQueue: "FifoQueue"
        case .contentBasedDeduplication: "ContentBasedDeduplication"
        case .kmsMasterKeyId: "KmsMasterKeyId"
        case .kmsDataKeyReusePeriodSeconds: "KmsDataKeyReusePeriodSeconds"
        case .deduplicationScope: "DeduplicationScope"
        case .fifoThroughputLimit: "FifoThroughputLimit"
        case .redriveAllowPolicy: "RedriveAllowPolicy"
        case .sqsManagedSseEnabled: "SqsManagedSseEnabled"
        case .other(let value): value
        }
    }
}

extension AmazonSQSContracts.API.Request.GetQueueAttributes {
    public enum AttributeNames: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case policy
        case visibilityTimeout
        case maximumMessageSize
        case messageRetentionPeriod
        case approximateNumberOfMessages
        case approximateNumberOfMessagesNotVisible
        case createdTimestamp
        case lastModifiedTimestamp
        case queueArn
        case approximateNumberOfMessagesDelayed
        case delaySeconds
        case receiveMessageWaitTimeSeconds
        case redrivePolicy
        case fifoQueue
        case contentBasedDeduplication
        case kmsMasterKeyId
        case kmsDataKeyReusePeriodSeconds
        case deduplicationScope
        case fifoThroughputLimit
        case redriveAllowPolicy
        case sqsManagedSseEnabled
        case other(String)
    }
}

extension AmazonSQSContracts.API.Request.ReceiveMessage.AttributeNames {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "All": .all
            case "Policy": .policy
            case "VisibilityTimeout": .visibilityTimeout
            case "MaximumMessageSize": .maximumMessageSize
            case "MessageRetentionPeriod": .messageRetentionPeriod
            case "ApproximateNumberOfMessages": .approximateNumberOfMessages
            case "ApproximateNumberOfMessagesNotVisible": .approximateNumberOfMessagesNotVisible
            case "CreatedTimestamp": .createdTimestamp
            case "LastModifiedTimestamp": .lastModifiedTimestamp
            case "QueueArn": .queueArn
            case "ApproximateNumberOfMessagesDelayed": .approximateNumberOfMessagesDelayed
            case "DelaySeconds": .delaySeconds
            case "ReceiveMessageWaitTimeSeconds": .receiveMessageWaitTimeSeconds
            case "RedrivePolicy": .redrivePolicy
            case "FifoQueue": .fifoQueue
            case "ContentBasedDeduplication": .contentBasedDeduplication
            case "KmsMasterKeyId": .kmsMasterKeyId
            case "KmsDataKeyReusePeriodSeconds": .kmsDataKeyReusePeriodSeconds
            case "DeduplicationScope": .deduplicationScope
            case "FifoThroughputLimit": .fifoThroughputLimit
            case "RedriveAllowPolicy": .redriveAllowPolicy
            case "SqsManagedSseEnabled": .sqsManagedSseEnabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "All"
        case .policy: "Policy"
        case .visibilityTimeout: "VisibilityTimeout"
        case .maximumMessageSize: "MaximumMessageSize"
        case .messageRetentionPeriod: "MessageRetentionPeriod"
        case .approximateNumberOfMessages: "ApproximateNumberOfMessages"
        case .approximateNumberOfMessagesNotVisible: "ApproximateNumberOfMessagesNotVisible"
        case .createdTimestamp: "CreatedTimestamp"
        case .lastModifiedTimestamp: "LastModifiedTimestamp"
        case .queueArn: "QueueArn"
        case .approximateNumberOfMessagesDelayed: "ApproximateNumberOfMessagesDelayed"
        case .delaySeconds: "DelaySeconds"
        case .receiveMessageWaitTimeSeconds: "ReceiveMessageWaitTimeSeconds"
        case .redrivePolicy: "RedrivePolicy"
        case .fifoQueue: "FifoQueue"
        case .contentBasedDeduplication: "ContentBasedDeduplication"
        case .kmsMasterKeyId: "KmsMasterKeyId"
        case .kmsDataKeyReusePeriodSeconds: "KmsDataKeyReusePeriodSeconds"
        case .deduplicationScope: "DeduplicationScope"
        case .fifoThroughputLimit: "FifoThroughputLimit"
        case .redriveAllowPolicy: "RedriveAllowPolicy"
        case .sqsManagedSseEnabled: "SqsManagedSseEnabled"
        case .other(let value): value
        }
    }
}

extension AmazonSQSContracts.API.Request.ReceiveMessage.MessageSystemAttributeNames {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "All": .all
            case "SenderId": .senderId
            case "SentTimestamp": .sentTimestamp
            case "ApproximateReceiveCount": .approximateReceiveCount
            case "ApproximateFirstReceiveTimestamp": .approximateFirstReceiveTimestamp
            case "SequenceNumber": .sequenceNumber
            case "MessageDeduplicationId": .messageDeduplicationId
            case "MessageGroupId": .messageGroupId
            case "AWSTraceHeader": .awsTraceHeader
            case "DeadLetterQueueSourceArn": .deadLetterQueueSourceArn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "All"
        case .senderId: "SenderId"
        case .sentTimestamp: "SentTimestamp"
        case .approximateReceiveCount: "ApproximateReceiveCount"
        case .approximateFirstReceiveTimestamp: "ApproximateFirstReceiveTimestamp"
        case .sequenceNumber: "SequenceNumber"
        case .messageDeduplicationId: "MessageDeduplicationId"
        case .messageGroupId: "MessageGroupId"
        case .awsTraceHeader: "AWSTraceHeader"
        case .deadLetterQueueSourceArn: "DeadLetterQueueSourceArn"
        case .other(let value): value
        }
    }
}

extension AmazonSQSContracts.API.Request.ReceiveMessage {
    public enum AttributeNames: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case policy
        case visibilityTimeout
        case maximumMessageSize
        case messageRetentionPeriod
        case approximateNumberOfMessages
        case approximateNumberOfMessagesNotVisible
        case createdTimestamp
        case lastModifiedTimestamp
        case queueArn
        case approximateNumberOfMessagesDelayed
        case delaySeconds
        case receiveMessageWaitTimeSeconds
        case redrivePolicy
        case fifoQueue
        case contentBasedDeduplication
        case kmsMasterKeyId
        case kmsDataKeyReusePeriodSeconds
        case deduplicationScope
        case fifoThroughputLimit
        case redriveAllowPolicy
        case sqsManagedSseEnabled
        case other(String)
    }
}

extension AmazonSQSContracts.API.Request.ReceiveMessage {
    public enum MessageSystemAttributeNames: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case senderId
        case sentTimestamp
        case approximateReceiveCount
        case approximateFirstReceiveTimestamp
        case sequenceNumber
        case messageDeduplicationId
        case messageGroupId
        case awsTraceHeader
        case deadLetterQueueSourceArn
        case other(String)
    }
}
