#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Elastic_Elasticsearch_Contracts_8
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("ElasticElasticsearchContracts8.TermsEnum.Get.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts8.TermsEnum.Get.route) }
            Self.record("ElasticElasticsearchContracts8.TermsEnum.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts8.TermsEnum.Run.route) }
            Self.record("ElasticElasticsearchContracts8.Termvectors.GetIndexId.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts8.Termvectors.GetIndexId.route) }
            Self.record("ElasticElasticsearchContracts8.Termvectors.IndexId.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts8.Termvectors.IndexId.route) }
            Self.record("ElasticElasticsearchContracts8.Termvectors.GetIndexQuery.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts8.Termvectors.GetIndexQuery.route) }
            Self.record("ElasticElasticsearchContracts8.Termvectors.IndexQuery.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts8.Termvectors.IndexQuery.route) }
            Self.record("ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Get.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Get.route)
            }
            Self.record("ElasticElasticsearchContracts8.TextStructure.FindMessageStructure.Get.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts8.TextStructure.FindMessageStructure.Get.route)
            }
            Self.record("ElasticElasticsearchContracts8.TextStructure.FindMessageStructure.Run.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts8.TextStructure.FindMessageStructure.Run.route)
            }
            Self.record("ElasticElasticsearchContracts8.TextStructure.FindStructure.Run.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts8.TextStructure.FindStructure.Run.route)
            }
            Self.record("ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.Get.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.Get.route)
            }
            Self.record("ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.Run.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.Run.route)
            }
            Self.record("ElasticElasticsearchContracts8.Transform.NodeStats.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts8.Transform.NodeStats.Get.route) }
            Self.record("ElasticElasticsearchContracts8.Transform.Stats.Get.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts8.Transform.Stats.Get.route) }
            Self.record("ElasticElasticsearchContracts8.Transform.Preview.GetTransformId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts8.Transform.Preview.GetTransformId.route)
            }
            Self.record("ElasticElasticsearchContracts8.Transform.Preview.TransformId.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts8.Transform.Preview.TransformId.route) }
            Self.record("ElasticElasticsearchContracts8.Transform.Preview.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts8.Transform.Preview.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts8.Transform.Preview.Query.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts8.Transform.Preview.Query.route) }
            Self.record("ElasticElasticsearchContracts8.Transform.SetUpgradeMode.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts8.Transform.SetUpgradeMode.Run.route) }
            Self.record("ElasticElasticsearchContracts8.Transform.Upgrade.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts8.Transform.Upgrade.Run.route) }
            Self.record("ElasticElasticsearchContracts8.Transform.GetTransformId.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts8.Transform.GetTransformId.route) }
            Self.record("ElasticElasticsearchContracts8.Transform.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts8.Transform.Replace.route) }
            Self.record("ElasticElasticsearchContracts8.Transform.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts8.Transform.Delete.route) }
            Self.record("ElasticElasticsearchContracts8.Transform.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts8.Transform.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts8.Transform.Reset.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts8.Transform.Reset.route) }
            Self.record("ElasticElasticsearchContracts8.Transform.ScheduleNow.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts8.Transform.ScheduleNow.route) }
            Self.record("ElasticElasticsearchContracts8.Transform.Start.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts8.Transform.Start.route) }
            Self.record("ElasticElasticsearchContracts8.Transform.Stop.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts8.Transform.Stop.route) }
            Self.record("ElasticElasticsearchContracts8.Transform.Update.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts8.Transform.Update.route) }
            Self.record("ElasticElasticsearchContracts8.Update.Update.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts8.Update.Update.route) }
            Self.record("ElasticElasticsearchContracts8.UpdateByQuery.Rethrottle.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts8.UpdateByQuery.Rethrottle.route) }
            Self.record("ElasticElasticsearchContracts8.Watcher.Watch.Ack.WatchId.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts8.Watcher.Watch.Ack.WatchId.route) }
            Self.record("ElasticElasticsearchContracts8.Watcher.Watch.Ack.PutWatchId.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts8.Watcher.Watch.Ack.PutWatchId.route) }
            Self.record("ElasticElasticsearchContracts8.Watcher.Watch.Ack.WatchIdActionId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts8.Watcher.Watch.Ack.WatchIdActionId.route)
            }
            Self.record("ElasticElasticsearchContracts8.Watcher.Watch.Ack.PutWatchIdActionId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts8.Watcher.Watch.Ack.PutWatchIdActionId.route)
            }
            Self.record("ElasticElasticsearchContracts8.Watcher.Watch.Activate.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts8.Watcher.Watch.Activate.Run.route) }
            Self.record("ElasticElasticsearchContracts8.Watcher.Watch.Activate.Put.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts8.Watcher.Watch.Activate.Put.route) }
            Self.record("ElasticElasticsearchContracts8.Watcher.Watch.Deactivate.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts8.Watcher.Watch.Deactivate.Run.route) }
            Self.record("ElasticElasticsearchContracts8.Watcher.Watch.Deactivate.Put.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts8.Watcher.Watch.Deactivate.Put.route) }
            Self.record("ElasticElasticsearchContracts8.Watcher.Watch.Execute.Id.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts8.Watcher.Watch.Execute.Id.route) }
            Self.record("ElasticElasticsearchContracts8.Watcher.Watch.Execute.PutId.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts8.Watcher.Watch.Execute.PutId.route) }
            Self.record("ElasticElasticsearchContracts8.Watcher.Watch.Execute.Query.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts8.Watcher.Watch.Execute.Query.route) }
            Self.record("ElasticElasticsearchContracts8.Watcher.Watch.Execute.PutQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts8.Watcher.Watch.Execute.PutQuery.route) }
            Self.record("ElasticElasticsearchContracts8.Watcher.Watch.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts8.Watcher.Watch.Get.route) }
            Self.record("ElasticElasticsearchContracts8.Watcher.Watch.Post.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts8.Watcher.Watch.Post.route) }
            Self.record("ElasticElasticsearchContracts8.Watcher.Watch.Replace.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts8.Watcher.Watch.Replace.route) }
            Self.record("ElasticElasticsearchContracts8.Watcher.Watch.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts8.Watcher.Watch.Delete.route) }
            Self.record("ElasticElasticsearchContracts8.Watcher.Settings.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts8.Watcher.Settings.Get.route) }
            Self.record("ElasticElasticsearchContracts8.Watcher.Settings.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts8.Watcher.Settings.Replace.route) }
            Self.record("ElasticElasticsearchContracts8.Watcher.Query.Watches.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts8.Watcher.Query.Watches.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("ElasticElasticsearchContracts8.Watcher.Query.Watches.Create.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts8.Watcher.Query.Watches.Create.route) }
            Self.record("ElasticElasticsearchContracts8.Watcher.Start.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts8.Watcher.Start.Run.route) }
            Self.record("ElasticElasticsearchContracts8.Watcher.Stats.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts8.Watcher.Stats.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts8.Watcher.Stats.GetMetric.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts8.Watcher.Stats.GetMetric.route) }
            Self.record("ElasticElasticsearchContracts8.Watcher.Stop.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts8.Watcher.Stop.Run.route) }
            Self.record("ElasticElasticsearchContracts8.Xpack.Usage.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts8.Xpack.Usage.Get.route) }
            Self.record("ElasticElasticsearchContracts8.Xpack.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts8.Xpack.Get.route) }
        }
    }
#endif
