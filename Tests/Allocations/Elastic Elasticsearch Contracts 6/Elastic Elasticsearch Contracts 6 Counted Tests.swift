#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Elastic_Elasticsearch_Contracts_6
    import Testing

    extension Allocations {
        @Test
        func `Replies with a vector tile`() {
            Self.record("ElasticElasticsearchContracts6.Mvt.Get.reply", expected: 1) {
                Benchmark.consume(ElasticElasticsearchContracts6.Mvt.Get.reply)
            }
            Self.record("ElasticElasticsearchContracts6.Mvt.Run.reply", expected: 1) {
                Benchmark.consume(ElasticElasticsearchContracts6.Mvt.Run.reply)
            }
        }
    }
#endif
