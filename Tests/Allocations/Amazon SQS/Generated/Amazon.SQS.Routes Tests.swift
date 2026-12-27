#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_SQS
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSQSContracts.API.AddPermission.route", expected: 1) { Benchmark.consume(AmazonSQSContracts.API.AddPermission.route) }
            Self.record("AmazonSQSContracts.API.CancelMessageMoveTask.route", expected: 1) { Benchmark.consume(AmazonSQSContracts.API.CancelMessageMoveTask.route) }
            Self.record("AmazonSQSContracts.API.ChangeMessageVisibility.route", expected: 1) { Benchmark.consume(AmazonSQSContracts.API.ChangeMessageVisibility.route) }
            Self.record("AmazonSQSContracts.API.ChangeMessageVisibilityBatch.route", expected: 1) { Benchmark.consume(AmazonSQSContracts.API.ChangeMessageVisibilityBatch.route) }
            Self.record("AmazonSQSContracts.API.CreateQueue.route", expected: 1) { Benchmark.consume(AmazonSQSContracts.API.CreateQueue.route) }
            Self.record("AmazonSQSContracts.API.DeleteMessage.route", expected: 1) { Benchmark.consume(AmazonSQSContracts.API.DeleteMessage.route) }
            Self.record("AmazonSQSContracts.API.DeleteMessageBatch.route", expected: 1) { Benchmark.consume(AmazonSQSContracts.API.DeleteMessageBatch.route) }
            Self.record("AmazonSQSContracts.API.DeleteQueue.route", expected: 1) { Benchmark.consume(AmazonSQSContracts.API.DeleteQueue.route) }
            Self.record("AmazonSQSContracts.API.GetQueueAttributes.route", expected: 1) { Benchmark.consume(AmazonSQSContracts.API.GetQueueAttributes.route) }
            Self.record("AmazonSQSContracts.API.GetQueueUrl.route", expected: 1) { Benchmark.consume(AmazonSQSContracts.API.GetQueueUrl.route) }
            Self.record("AmazonSQSContracts.API.ListDeadLetterSourceQueues.route", expected: 1) { Benchmark.consume(AmazonSQSContracts.API.ListDeadLetterSourceQueues.route) }
            Self.record("AmazonSQSContracts.API.ListMessageMoveTasks.route", expected: 1) { Benchmark.consume(AmazonSQSContracts.API.ListMessageMoveTasks.route) }
            Self.record("AmazonSQSContracts.API.ListQueueTags.route", expected: 1) { Benchmark.consume(AmazonSQSContracts.API.ListQueueTags.route) }
            Self.record("AmazonSQSContracts.API.ListQueues.route", expected: 1) { Benchmark.consume(AmazonSQSContracts.API.ListQueues.route) }
            Self.record("AmazonSQSContracts.API.PurgeQueue.route", expected: 1) { Benchmark.consume(AmazonSQSContracts.API.PurgeQueue.route) }
            Self.record("AmazonSQSContracts.API.ReceiveMessage.route", expected: 1) { Benchmark.consume(AmazonSQSContracts.API.ReceiveMessage.route) }
            Self.record("AmazonSQSContracts.API.RemovePermission.route", expected: 1) { Benchmark.consume(AmazonSQSContracts.API.RemovePermission.route) }
            Self.record("AmazonSQSContracts.API.SendMessage.route", expected: 1) { Benchmark.consume(AmazonSQSContracts.API.SendMessage.route) }
            Self.record("AmazonSQSContracts.API.SendMessageBatch.route", expected: 1) { Benchmark.consume(AmazonSQSContracts.API.SendMessageBatch.route) }
            Self.record("AmazonSQSContracts.API.SetQueueAttributes.route", expected: 1) { Benchmark.consume(AmazonSQSContracts.API.SetQueueAttributes.route) }
            Self.record("AmazonSQSContracts.API.StartMessageMoveTask.route", expected: 1) { Benchmark.consume(AmazonSQSContracts.API.StartMessageMoveTask.route) }
            Self.record("AmazonSQSContracts.API.TagQueue.route", expected: 1) { Benchmark.consume(AmazonSQSContracts.API.TagQueue.route) }
            Self.record("AmazonSQSContracts.API.UntagQueue.route", expected: 1) { Benchmark.consume(AmazonSQSContracts.API.UntagQueue.route) }
        }
    }
#endif
