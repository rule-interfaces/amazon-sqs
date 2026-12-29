# amazon-sqs

An unofficial interface for the Amazon API. Not affiliated with or endorsed by Amazon.

Amazon's Simple Queue Service (SQS) as a typed Swift interface.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/amazon-sqs", branch: "main")`
- `.product(name: "Amazon SQS", package: "amazon-sqs")`
- `.product(name: "Amazon SQS HTTP Client", package: "amazon-sqs")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Amazon SQS Test Support", package: "amazon-sqs")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Amazon SQS` (library)
- `Amazon SQS HTTP Client` (library)
- `Amazon SQS Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Amazon_SQS

- `Amazon.SQS.API` (typealias)
- `Amazon.SQS.Path` (struct)
- `AmazonSQSContracts` (enum)
- `AmazonSQSContracts.API` (struct)
- `AmazonSQSContracts.API.Interface` (protocol)
- `AmazonSQSContracts.API.Request` (enum)
- `AmazonSQSContracts.API.Request.AddPermission` (struct)
- `AmazonSQSContracts.API.Request.CancelMessageMoveTask` (struct)
- `AmazonSQSContracts.API.Request.ChangeMessageVisibility` (struct)
- `AmazonSQSContracts.API.Request.ChangeMessageVisibilityBatch` (struct)
- `AmazonSQSContracts.API.Request.CreateQueue` (struct)
- `AmazonSQSContracts.API.Request.DeleteMessage` (struct)
- `AmazonSQSContracts.API.Request.DeleteMessageBatch` (struct)
- `AmazonSQSContracts.API.Request.DeleteQueue` (struct)
- `AmazonSQSContracts.API.Request.GetQueueAttributes` (struct)
- `AmazonSQSContracts.API.Request.GetQueueAttributes.AttributeNames` (enum)
- `AmazonSQSContracts.API.Request.GetQueueUrl` (struct)
- `AmazonSQSContracts.API.Request.ListDeadLetterSourceQueues` (struct)
- `AmazonSQSContracts.API.Request.ListMessageMoveTasks` (struct)
- `AmazonSQSContracts.API.Request.ListQueueTags` (struct)
- `AmazonSQSContracts.API.Request.ListQueues` (struct)
- `AmazonSQSContracts.API.Request.PurgeQueue` (struct)
- `AmazonSQSContracts.API.Request.ReceiveMessage` (struct)
- `AmazonSQSContracts.API.Request.ReceiveMessage.AttributeNames` (enum)
- `AmazonSQSContracts.API.Request.ReceiveMessage.MessageSystemAttributeNames` (enum)
- `AmazonSQSContracts.API.Request.RemovePermission` (struct)
- `AmazonSQSContracts.API.Request.SendMessage` (struct)
- `AmazonSQSContracts.API.Request.SendMessageBatch` (struct)
- `AmazonSQSContracts.API.Request.SetQueueAttributes` (struct)
- `AmazonSQSContracts.API.Request.StartMessageMoveTask` (struct)
- `AmazonSQSContracts.API.Request.TagQueue` (struct)
- `AmazonSQSContracts.API.Request.UntagQueue` (struct)

### Amazon_SQS_Test_Support

- `AmazonSQSContracts.API.Laws` (enum)

### Amazon_SQS_Types

- `Amazon.SQS` (enum)
- `Amazon.SQS.BatchResultErrorEntry` (struct)
- `Amazon.SQS.CancelMessageMoveTaskResult` (struct)
- `Amazon.SQS.ChangeMessageVisibilityBatchRequestEntry` (struct)
- `Amazon.SQS.ChangeMessageVisibilityBatchResult` (struct)
- `Amazon.SQS.ChangeMessageVisibilityBatchResultEntry` (struct)
- `Amazon.SQS.CreateQueueResult` (struct)
- `Amazon.SQS.DeleteMessageBatchRequestEntry` (struct)
- `Amazon.SQS.DeleteMessageBatchResult` (struct)
- `Amazon.SQS.DeleteMessageBatchResultEntry` (struct)
- `Amazon.SQS.Failure` (enum)
- `Amazon.SQS.Failure.Reason` (struct)
- `Amazon.SQS.Failure.Refusal` (struct)
- `Amazon.SQS.Failure.Refusal.Body` (typealias)
- `Amazon.SQS.Failure.Refusal.Buffer` (typealias)
- `Amazon.SQS.Failure.Refusal.Failure` (typealias)
- `Amazon.SQS.Failure.Refusal.Input` (typealias)
- `Amazon.SQS.Failure.Refusal.Output` (typealias)
- `Amazon.SQS.GetQueueAttributesResult` (struct)
- `Amazon.SQS.GetQueueUrlResult` (struct)
- `Amazon.SQS.ListDeadLetterSourceQueuesResult` (struct)
- `Amazon.SQS.ListMessageMoveTasksResult` (struct)
- `Amazon.SQS.ListMessageMoveTasksResultEntry` (struct)
- `Amazon.SQS.ListQueueTagsResult` (struct)
- `Amazon.SQS.ListQueuesResult` (struct)
- `Amazon.SQS.Message` (struct)
- `Amazon.SQS.MessageAttributeValue` (struct)
- `Amazon.SQS.MessageSystemAttributeValue` (struct)
- `Amazon.SQS.ReceiveMessageResult` (struct)
- `Amazon.SQS.SendMessageBatchRequestEntry` (struct)
- `Amazon.SQS.SendMessageBatchResult` (struct)
- `Amazon.SQS.SendMessageBatchResultEntry` (struct)
- `Amazon.SQS.SendMessageResult` (struct)
- `Amazon.SQS.StartMessageMoveTaskResult` (struct)

## Operations

### `AmazonSQSContracts.API`

- `addPermission(_:)`: `POST /`
- `cancelMessageMoveTask(_:)`: `POST /`
- `changeMessageVisibility(_:)`: `POST /`
- `changeMessageVisibilityBatch(_:)`: `POST /`
- `createQueue(_:)`: `POST /`
- `deleteMessage(_:)`: `POST /`
- `deleteMessageBatch(_:)`: `POST /`
- `deleteQueue(_:)`: `POST /`
- `getQueueAttributes(_:)`: `POST /`
- `getQueueUrl(_:)`: `POST /`
- `listDeadLetterSourceQueues(_:)`: `POST /`
- `listMessageMoveTasks(_:)`: `POST /`
- `listQueueTags(_:)`: `POST /`
- `listQueues(_:)`: `POST /`
- `purgeQueue(_:)`: `POST /`
- `receiveMessage(_:)`: `POST /`
- `removePermission(_:)`: `POST /`
- `sendMessage(_:)`: `POST /`
- `sendMessageBatch(_:)`: `POST /`
- `setQueueAttributes(_:)`: `POST /`
- `startMessageMoveTask(_:)`: `POST /`
- `tagQueue(_:)`: `POST /`
- `untagQueue(_:)`: `POST /`

## Laws

- `Amazon.SQS.API.Laws.reads(_:)`

## Left out

- The addresses of Amazon's other partitions (China, GovCloud): give `HTTP.Client.origin` an address of your own.
- Signature Version 4A: requests are signed with Version 4.
- The message checksums: `md5OfMessageBody` and the other MD5 members are given as Amazon sends them, and no call compares them with what was sent or received, as Amazon's SDKs do.
- The older query codes Amazon also sends with a refusal in the header `x-amzn-query-error`, such as `AWS.SimpleQueueService.NonExistentQueue`: `Amazon.SQS.Failure.Reason` holds the error's name in the model, such as `QueueDoesNotExist`.
- The members some refusals add beside the code and the message.

## Notice

`Tests/Fixtures/smithy.json` is Amazon's own model of the service, 23 operations, copied unchanged from [aws/api-models-aws](https://github.com/aws/api-models-aws/blob/2db75858fb106a3570a7f936172e785c7b2f12c1/models/sqs/service/2012-11-05/sqs-2012-11-05.json). It keeps its own licence, the Apache License 2.0 in `Tests/Fixtures/LICENSE`, with Amazon's notice in `Tests/Fixtures/NOTICE`; so does `Tests/Fixtures/openapi.json`, which [amazon-smithy](https://github.com/rule-codes/amazon-smithy) makes from it. The licences of this package cover only what we add. This package is independent of Amazon, which neither makes nor endorses it.

`swift run --traits Generator "Amazon SQS Generator" generate` writes the description and the code again, and `coverage` in the place of `generate` lists what is missing.

`Amazon.SQS.client(credential:region:now:over:)` signs each call. The model states no examples, so the tests read and write requests and replies made from its members; no call was made to Amazon.
