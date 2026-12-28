#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Elastic_Elasticsearch_Types_1
    import Testing

    extension Allocations {
        @Test
        func `Box of a large property`() {
            Self.record("Elastic.Elasticsearch.Indirect.init(_:)", expected: 1) {
                Benchmark.consume(Elastic.Elasticsearch.Indirect(1))
            }
        }
    }
#endif
