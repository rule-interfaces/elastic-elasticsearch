#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Elastic_Elasticsearch_Calls_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("ElasticElasticsearchContracts.API.AsyncSearchIndex.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts.API.AsyncSearchIndex.route) }
            Self.record("ElasticElasticsearchContracts.API.DeleteByQueryIndex.route", expected: 6) { Benchmark.consume(ElasticElasticsearchContracts.API.DeleteByQueryIndex.route) }
            Self.record("ElasticElasticsearchContracts.API.Close.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts.API.Close.route) }
            Self.record("ElasticElasticsearchContracts.API.GetIndex.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts.API.GetIndex.route) }
            Self.record("ElasticElasticsearchContracts.API.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts.API.Replace.route) }
            Self.record("ElasticElasticsearchContracts.API.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts.API.Delete.route) }
            Self.record("ElasticElasticsearchContracts.API.HeadIndex.route", expected: 1) { Benchmark.consume(ElasticElasticsearchContracts.API.HeadIndex.route) }
            Self.record("ElasticElasticsearchContracts.API.DiskUsage.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts.API.DiskUsage.route) }
            Self.record("ElasticElasticsearchContracts.API.ForcemergeIndex.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts.API.ForcemergeIndex.route) }
            Self.record("ElasticElasticsearchContracts.API.Open.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts.API.Open.route) }
            Self.record("ElasticElasticsearchContracts.API.Get.route", expected: 1) { Benchmark.consume(ElasticElasticsearchContracts.API.Get.route) }
            Self.record("ElasticElasticsearchContracts.API.Head.route", expected: 1) { Benchmark.consume(ElasticElasticsearchContracts.API.Head.route) }
            Self.record("ElasticElasticsearchContracts.API.PitIndex.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts.API.PitIndex.route) }
            Self.record("ElasticElasticsearchContracts.API.UpdateByQueryIndex.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts.API.UpdateByQueryIndex.route) }
        }
    }
#endif
