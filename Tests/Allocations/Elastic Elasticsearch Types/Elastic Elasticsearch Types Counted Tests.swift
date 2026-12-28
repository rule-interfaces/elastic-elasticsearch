#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Elastic_Elasticsearch_Types
    import Elastic_Elasticsearch_Types_1
    import Testing

    extension Allocations {
        @Test
        func `Explanation of a refusal`() {
            Self.record("Elastic.Elasticsearch.Failure.Explanation.init(type:reason:)", expected: 3) {
                Benchmark.consume(Elastic.Elasticsearch.Failure.Explanation(type: "a", reason: "b"))
            }
        }
    }
#endif
