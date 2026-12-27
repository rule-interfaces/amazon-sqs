public import Amazon_SQS_Types

extension Amazon.SQS {
    public struct Path: Sendable {
        package let contract: AmazonSQSContracts.API

        public init(_ api: AmazonSQSContracts.API) { contract = api }
    }
}

extension Amazon.SQS.Path {
    public func addPermission(queueUrl: String, label: String, awsAccountIds: [String], actions: [String]) async throws(Amazon.SQS.Failure) {
        try await self.contract.addPermission(AmazonSQSContracts.API.Request.AddPermission(queueUrl: queueUrl, label: label, awsAccountIds: awsAccountIds, actions: actions))
    }

    public func cancelMessageMoveTask(taskHandle: String) async throws(Amazon.SQS.Failure) -> Amazon.SQS.CancelMessageMoveTaskResult {
        try await self.contract.cancelMessageMoveTask(AmazonSQSContracts.API.Request.CancelMessageMoveTask(taskHandle: taskHandle))
    }

    public func changeMessageVisibility(queueUrl: String, receiptHandle: String, visibilityTimeout: Int32) async throws(Amazon.SQS.Failure) {
        try await self.contract.changeMessageVisibility(AmazonSQSContracts.API.Request.ChangeMessageVisibility(queueUrl: queueUrl, receiptHandle: receiptHandle, visibilityTimeout: visibilityTimeout))
    }

    public func changeMessageVisibilityBatch(
        queueUrl: String,
        entries: [Amazon.SQS.ChangeMessageVisibilityBatchRequestEntry]
    ) async throws(Amazon.SQS.Failure) -> Amazon.SQS.ChangeMessageVisibilityBatchResult {
        try await self.contract.changeMessageVisibilityBatch(AmazonSQSContracts.API.Request.ChangeMessageVisibilityBatch(queueUrl: queueUrl, entries: entries))
    }

    public func createQueue(queueName: String, attributes: [String: String]? = nil, tags: [String: String]? = nil) async throws(Amazon.SQS.Failure) -> Amazon.SQS.CreateQueueResult {
        try await self.contract.createQueue(AmazonSQSContracts.API.Request.CreateQueue(queueName: queueName, attributes: attributes, tags: tags))
    }

    public func deleteMessage(queueUrl: String, receiptHandle: String) async throws(Amazon.SQS.Failure) {
        try await self.contract.deleteMessage(AmazonSQSContracts.API.Request.DeleteMessage(queueUrl: queueUrl, receiptHandle: receiptHandle))
    }

    public func deleteMessageBatch(queueUrl: String, entries: [Amazon.SQS.DeleteMessageBatchRequestEntry]) async throws(Amazon.SQS.Failure) -> Amazon.SQS.DeleteMessageBatchResult {
        try await self.contract.deleteMessageBatch(AmazonSQSContracts.API.Request.DeleteMessageBatch(queueUrl: queueUrl, entries: entries))
    }

    public func deleteQueue(queueUrl: String) async throws(Amazon.SQS.Failure) { try await self.contract.deleteQueue(AmazonSQSContracts.API.Request.DeleteQueue(queueUrl: queueUrl)) }

    public func getQueueAttributes(
        queueUrl: String,
        attributeNames: [AmazonSQSContracts.API.Request.GetQueueAttributes.AttributeNames]? = nil
    ) async throws(Amazon.SQS.Failure) -> Amazon.SQS.GetQueueAttributesResult {
        try await self.contract.getQueueAttributes(AmazonSQSContracts.API.Request.GetQueueAttributes(queueUrl: queueUrl, attributeNames: attributeNames))
    }

    public func getQueueUrl(queueName: String, queueOwnerAwsAccountId: String? = nil) async throws(Amazon.SQS.Failure) -> Amazon.SQS.GetQueueUrlResult {
        try await self.contract.getQueueUrl(AmazonSQSContracts.API.Request.GetQueueUrl(queueName: queueName, queueOwnerAwsAccountId: queueOwnerAwsAccountId))
    }

    public func listDeadLetterSourceQueues(queueUrl: String, nextToken: String? = nil, maxResults: Int32? = nil) async throws(Amazon.SQS.Failure) -> Amazon.SQS.ListDeadLetterSourceQueuesResult {
        try await self.contract.listDeadLetterSourceQueues(AmazonSQSContracts.API.Request.ListDeadLetterSourceQueues(queueUrl: queueUrl, nextToken: nextToken, maxResults: maxResults))
    }

    public func listMessageMoveTasks(sourceArn: String, maxResults: Int32? = nil) async throws(Amazon.SQS.Failure) -> Amazon.SQS.ListMessageMoveTasksResult {
        try await self.contract.listMessageMoveTasks(AmazonSQSContracts.API.Request.ListMessageMoveTasks(sourceArn: sourceArn, maxResults: maxResults))
    }

    public func listQueueTags(queueUrl: String) async throws(Amazon.SQS.Failure) -> Amazon.SQS.ListQueueTagsResult {
        try await self.contract.listQueueTags(AmazonSQSContracts.API.Request.ListQueueTags(queueUrl: queueUrl))
    }

    public func listQueues(queueNamePrefix: String? = nil, nextToken: String? = nil, maxResults: Int32? = nil) async throws(Amazon.SQS.Failure) -> Amazon.SQS.ListQueuesResult {
        try await self.contract.listQueues(AmazonSQSContracts.API.Request.ListQueues(queueNamePrefix: queueNamePrefix, nextToken: nextToken, maxResults: maxResults))
    }

    public func purgeQueue(queueUrl: String) async throws(Amazon.SQS.Failure) { try await self.contract.purgeQueue(AmazonSQSContracts.API.Request.PurgeQueue(queueUrl: queueUrl)) }

    public func receiveMessage(
        queueUrl: String,
        attributeNames: [AmazonSQSContracts.API.Request.ReceiveMessage.AttributeNames]? = nil,
        messageSystemAttributeNames: [AmazonSQSContracts.API.Request.ReceiveMessage.MessageSystemAttributeNames]? = nil,
        messageAttributeNames: [String]? = nil,
        maxNumberOfMessages: Int32? = nil,
        visibilityTimeout: Int32? = nil,
        waitTimeSeconds: Int32? = nil,
        receiveRequestAttemptId: String? = nil
    ) async throws(Amazon.SQS.Failure) -> Amazon.SQS.ReceiveMessageResult {
        try await self.contract.receiveMessage(
            AmazonSQSContracts.API.Request.ReceiveMessage(
                queueUrl: queueUrl,
                attributeNames: attributeNames,
                messageSystemAttributeNames: messageSystemAttributeNames,
                messageAttributeNames: messageAttributeNames,
                maxNumberOfMessages: maxNumberOfMessages,
                visibilityTimeout: visibilityTimeout,
                waitTimeSeconds: waitTimeSeconds,
                receiveRequestAttemptId: receiveRequestAttemptId
            )
        )
    }

    public func removePermission(queueUrl: String, label: String) async throws(Amazon.SQS.Failure) {
        try await self.contract.removePermission(AmazonSQSContracts.API.Request.RemovePermission(queueUrl: queueUrl, label: label))
    }

    public func sendMessage(
        queueUrl: String,
        messageBody: String,
        delaySeconds: Int32? = nil,
        messageAttributes: [String: Amazon.SQS.MessageAttributeValue]? = nil,
        messageSystemAttributes: [String: Amazon.SQS.MessageSystemAttributeValue]? = nil,
        messageDeduplicationId: String? = nil,
        messageGroupId: String? = nil
    ) async throws(Amazon.SQS.Failure) -> Amazon.SQS.SendMessageResult {
        try await self.contract.sendMessage(
            AmazonSQSContracts.API.Request.SendMessage(
                queueUrl: queueUrl,
                messageBody: messageBody,
                delaySeconds: delaySeconds,
                messageAttributes: messageAttributes,
                messageSystemAttributes: messageSystemAttributes,
                messageDeduplicationId: messageDeduplicationId,
                messageGroupId: messageGroupId
            )
        )
    }

    public func sendMessageBatch(queueUrl: String, entries: [Amazon.SQS.SendMessageBatchRequestEntry]) async throws(Amazon.SQS.Failure) -> Amazon.SQS.SendMessageBatchResult {
        try await self.contract.sendMessageBatch(AmazonSQSContracts.API.Request.SendMessageBatch(queueUrl: queueUrl, entries: entries))
    }

    public func setQueueAttributes(queueUrl: String, attributes: [String: String]) async throws(Amazon.SQS.Failure) {
        try await self.contract.setQueueAttributes(AmazonSQSContracts.API.Request.SetQueueAttributes(queueUrl: queueUrl, attributes: attributes))
    }

    public func startMessageMoveTask(
        sourceArn: String,
        destinationArn: String? = nil,
        maxNumberOfMessagesPerSecond: Int32? = nil
    ) async throws(Amazon.SQS.Failure) -> Amazon.SQS.StartMessageMoveTaskResult {
        try await self.contract.startMessageMoveTask(
            AmazonSQSContracts.API.Request.StartMessageMoveTask(sourceArn: sourceArn, destinationArn: destinationArn, maxNumberOfMessagesPerSecond: maxNumberOfMessagesPerSecond)
        )
    }

    public func tagQueue(queueUrl: String, tags: [String: String]) async throws(Amazon.SQS.Failure) {
        try await self.contract.tagQueue(AmazonSQSContracts.API.Request.TagQueue(queueUrl: queueUrl, tags: tags))
    }

    public func untagQueue(queueUrl: String, tagKeys: [String]) async throws(Amazon.SQS.Failure) {
        try await self.contract.untagQueue(AmazonSQSContracts.API.Request.UntagQueue(queueUrl: queueUrl, tagKeys: tagKeys))
    }
}
