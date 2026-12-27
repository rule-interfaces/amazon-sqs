#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_SQS
    import Benchmark
    import Testing

    extension Allocations {
        static let answers = Amazon.SQS.API(
            addPermission: { _ in },
            cancelMessageMoveTask: { _ in .init() },
            changeMessageVisibility: { _ in },
            changeMessageVisibilityBatch: { _ in .init(successful: [], failed: []) },
            createQueue: { _ in .init() },
            deleteMessage: { _ in },
            deleteMessageBatch: { _ in .init(successful: [], failed: []) },
            deleteQueue: { _ in },
            getQueueAttributes: { _ in .init() },
            getQueueUrl: { _ in .init() },
            listDeadLetterSourceQueues: { _ in .init(queueUrls: []) },
            listMessageMoveTasks: { _ in .init() },
            listQueueTags: { _ in .init() },
            listQueues: { _ in .init() },
            purgeQueue: { _ in },
            receiveMessage: { _ in .init() },
            removePermission: { _ in },
            sendMessage: { _ in .init() },
            sendMessageBatch: { _ in .init(successful: [], failed: []) },
            setQueueAttributes: { _ in },
            startMessageMoveTask: { _ in .init() },
            tagQueue: { _ in },
            untagQueue: { _ in }
        )

        static let path = Amazon.SQS.Path(answers)

        @Test
        func `Start of the chain of calls`() {
            let answers = Self.answers
            Self.record("Amazon.SQS.Path.init(_:)", expected: 0) { Benchmark.consume(Amazon.SQS.Path(answers)) }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Calls of the chain that change a queue`() async {
            let path = Self.path
            await Self.record("Amazon.SQS.Path.addPermission(queueUrl:label:awsAccountIds:actions:)", expected: 0) {
                do { try await path.addPermission(queueUrl: "value", label: "value", awsAccountIds: [], actions: []) } catch {}
            }
            await Self.record("Amazon.SQS.Path.cancelMessageMoveTask(taskHandle:)", expected: 0) {
                do { Benchmark.consume(try await path.cancelMessageMoveTask(taskHandle: "value")) } catch {}
            }
            await Self.record("Amazon.SQS.Path.createQueue(queueName:attributes:tags:)", expected: 0) {
                do { Benchmark.consume(try await path.createQueue(queueName: "value")) } catch {}
            }
            await Self.record("Amazon.SQS.Path.deleteQueue(queueUrl:)", expected: 0) {
                do { try await path.deleteQueue(queueUrl: "value") } catch {}
            }
            await Self.record("Amazon.SQS.Path.purgeQueue(queueUrl:)", expected: 0) {
                do { try await path.purgeQueue(queueUrl: "value") } catch {}
            }
            await Self.record("Amazon.SQS.Path.removePermission(queueUrl:label:)", expected: 0) {
                do { try await path.removePermission(queueUrl: "value", label: "value") } catch {}
            }
            await Self.record("Amazon.SQS.Path.setQueueAttributes(queueUrl:attributes:)", expected: 0) {
                do { try await path.setQueueAttributes(queueUrl: "value", attributes: [:]) } catch {}
            }
            await Self.record("Amazon.SQS.Path.startMessageMoveTask(sourceArn:destinationArn:maxNumberOfMessagesPerSecond:)", expected: 0) {
                do { Benchmark.consume(try await path.startMessageMoveTask(sourceArn: "value")) } catch {}
            }
            await Self.record("Amazon.SQS.Path.tagQueue(queueUrl:tags:)", expected: 0) {
                do { try await path.tagQueue(queueUrl: "value", tags: [:]) } catch {}
            }
            await Self.record("Amazon.SQS.Path.untagQueue(queueUrl:tagKeys:)", expected: 0) {
                do { try await path.untagQueue(queueUrl: "value", tagKeys: []) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Calls of the chain that read a queue`() async {
            let path = Self.path
            await Self.record("Amazon.SQS.Path.getQueueAttributes(queueUrl:attributeNames:)", expected: 0) {
                do { Benchmark.consume(try await path.getQueueAttributes(queueUrl: "value")) } catch {}
            }
            await Self.record("Amazon.SQS.Path.getQueueUrl(queueName:queueOwnerAwsAccountId:)", expected: 0) {
                do { Benchmark.consume(try await path.getQueueUrl(queueName: "value")) } catch {}
            }
            await Self.record("Amazon.SQS.Path.listDeadLetterSourceQueues(queueUrl:nextToken:maxResults:)", expected: 0) {
                do { Benchmark.consume(try await path.listDeadLetterSourceQueues(queueUrl: "value")) } catch {}
            }
            await Self.record("Amazon.SQS.Path.listMessageMoveTasks(sourceArn:maxResults:)", expected: 0) {
                do { Benchmark.consume(try await path.listMessageMoveTasks(sourceArn: "value")) } catch {}
            }
            await Self.record("Amazon.SQS.Path.listQueueTags(queueUrl:)", expected: 0) {
                do { Benchmark.consume(try await path.listQueueTags(queueUrl: "value")) } catch {}
            }
            await Self.record("Amazon.SQS.Path.listQueues(queueNamePrefix:nextToken:maxResults:)", expected: 0) {
                do { Benchmark.consume(try await path.listQueues()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Calls of the chain that move messages`() async {
            let path = Self.path
            await Self.record("Amazon.SQS.Path.changeMessageVisibility(queueUrl:receiptHandle:visibilityTimeout:)", expected: 0) {
                do { try await path.changeMessageVisibility(queueUrl: "value", receiptHandle: "value", visibilityTimeout: 0) } catch {}
            }
            await Self.record("Amazon.SQS.Path.changeMessageVisibilityBatch(queueUrl:entries:)", expected: 0) {
                do { Benchmark.consume(try await path.changeMessageVisibilityBatch(queueUrl: "value", entries: [])) } catch {}
            }
            await Self.record("Amazon.SQS.Path.deleteMessage(queueUrl:receiptHandle:)", expected: 0) {
                do { try await path.deleteMessage(queueUrl: "value", receiptHandle: "value") } catch {}
            }
            await Self.record("Amazon.SQS.Path.deleteMessageBatch(queueUrl:entries:)", expected: 0) {
                do { Benchmark.consume(try await path.deleteMessageBatch(queueUrl: "value", entries: [])) } catch {}
            }
            await Self.record(
                "Amazon.SQS.Path.receiveMessage(queueUrl:attributeNames:messageSystemAttributeNames:messageAttributeNames:maxNumberOfMessages:visibilityTimeout:waitTimeSeconds:receiveRequestAttemptId:)",
                expected: 0
            ) {
                do { Benchmark.consume(try await path.receiveMessage(queueUrl: "value")) } catch {}
            }
            // CEILING: the request of this many members takes its memory from the heap.
            await Self.record(
                "Amazon.SQS.Path.sendMessage(queueUrl:messageBody:delaySeconds:messageAttributes:messageSystemAttributes:messageDeduplicationId:messageGroupId:)",
                expected: 1
            ) {
                do { Benchmark.consume(try await path.sendMessage(queueUrl: "value", messageBody: "value")) } catch {}
            }
            await Self.record("Amazon.SQS.Path.sendMessageBatch(queueUrl:entries:)", expected: 0) {
                do { Benchmark.consume(try await path.sendMessageBatch(queueUrl: "value", entries: [])) } catch {}
            }
        }
    }
#endif
