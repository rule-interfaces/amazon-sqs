# amazon-sqs

An unofficial interface for the Amazon API. Not affiliated with Amazon.

Amazon's Simple Queue Service (SQS) as a typed Swift interface.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/amazon-sqs", branch: "main")`
- `.product(name: "Amazon SQS", package: "amazon-sqs")`
- `.product(name: "Amazon SQS HTTP Client", package: "amazon-sqs")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Amazon SQS Test Support", package: "amazon-sqs")`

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
