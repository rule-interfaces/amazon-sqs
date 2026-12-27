#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_SQS_Types
    import Benchmark
    import HTTP
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `Failure of a call`() {
            Self.record("Amazon.SQS.Failure.unreachable(_:)", expected: 0) {
                Benchmark.consume(Amazon.SQS.Failure.unreachable(HTTP.Router.Error.mismatch))
            }
            Self.record("Amazon.SQS.Failure.unreadable(_:)", expected: 0) {
                Benchmark.consume(Amazon.SQS.Failure.unreadable(.mismatch))
            }
        }

        @Test
        func `Refusal without a document`() {
            let refusal = Amazon.SQS.Failure.refusal
            let refused = Amazon.SQS.Failure.refused(.badRequest, reason: nil)
            Self.record("Amazon.SQS.Failure.Refusal.parse(_:)", expected: 0) {
                var response = HTTP.Router.Response(status: .badRequest)
                do throws(HTTP.Router.Error) { Benchmark.consume(try refusal.parse(&response)) } catch {}
            }
            Self.record("Amazon.SQS.Failure.Refusal.serialize(_:into:)", expected: 0) {
                var response = HTTP.Router.Response(status: .ok)
                do throws(HTTP.Router.Error) { try refusal.serialize(refused, into: &response) } catch {}
                Benchmark.consume(response)
            }
        }

        @Test
        func `Addresses of a region`() {
            Self.record("Amazon.SQS.origin(region:)", expected: 3) { Benchmark.consume(Amazon.SQS.origin()) }
            Self.record("Amazon.SQS.dualStackOrigin(region:)", expected: 2) { Benchmark.consume(Amazon.SQS.dualStackOrigin()) }
            Self.record("Amazon.SQS.fipsOrigin(region:)", expected: 3) { Benchmark.consume(Amazon.SQS.fipsOrigin()) }
            Self.record("Amazon.SQS.fipsDualStackOrigin(region:)", expected: 3) { Benchmark.consume(Amazon.SQS.fipsDualStackOrigin()) }
        }
    }
#endif
