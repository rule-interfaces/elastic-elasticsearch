#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Elastic_Elasticsearch_Types_1
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            do {
                let bytes = [Byte](utf8: "1")
                let coder = Elastic.Elasticsearch.Alternatives<Swift.Int64>(read: { _ in 1 }, write: { _ in JSON.null })
                Self.record("Elastic.Elasticsearch.Alternatives.parse(_:)", expected: 0) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = Elastic.Elasticsearch.Alternatives<Swift.Int64>(read: { _ in 1 }, write: { _ in JSON.null })
                let value = Swift.Int64(1)
                var buffer = Elastic.Elasticsearch.Alternatives<Swift.Int64>.Buffer()
                buffer.reserveCapacity(64)
                Self.record("Elastic.Elasticsearch.Alternatives.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
            Self.record("Elastic.Elasticsearch.Indirect.init(_:)", expected: 1) { Benchmark.consume(Elastic.Elasticsearch.Indirect<Swift.Int64>(1)) }
            do {
                let bytes = [Byte](utf8: "1")
                Self.record("Elastic.Elasticsearch.Indirect.Codec.parse(_:)", expected: 1) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try Elastic.Elasticsearch.Indirect<Swift.Int64>.coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = Elastic.Elasticsearch.Indirect<Swift.Int64>.coder
                let value = Elastic.Elasticsearch.Indirect<Swift.Int64>(1)
                var buffer = Elastic.Elasticsearch.Indirect<Swift.Int64>.Codec.Buffer()
                buffer.reserveCapacity(64)
                Self.record("Elastic.Elasticsearch.Indirect.Codec.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
        }
    }
#endif
