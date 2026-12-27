#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Elastic_Elasticsearch_Contracts_3
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("ElasticElasticsearchContracts3.Block.Replace.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Block.Replace.route) }
            Self.record("ElasticElasticsearchContracts3.Block.Delete.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Block.Delete.route) }
            Self.record("ElasticElasticsearchContracts3.Analyze.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Analyze.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts3.Analyze.Query.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Analyze.Query.route) }
            Self.record("ElasticElasticsearchContracts3.Analyze.GetIndex.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Analyze.GetIndex.route) }
            Self.record("ElasticElasticsearchContracts3.Analyze.Index.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Analyze.Index.route) }
            Self.record("ElasticElasticsearchContracts3.Migration.Reindex.Status.Get.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Migration.Reindex.Status.Get.route) }
            Self.record("ElasticElasticsearchContracts3.Migration.Reindex.Cancel.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Migration.Reindex.Cancel.route) }
            Self.record("ElasticElasticsearchContracts3.Migration.Reindex.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Migration.Reindex.Run.route) }
            Self.record("ElasticElasticsearchContracts3.Migration.Deprecations.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Migration.Deprecations.Get.route) }
            Self.record("ElasticElasticsearchContracts3.Migration.Deprecations.GetIndex.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts3.Migration.Deprecations.GetIndex.route)
            }
            Self.record("ElasticElasticsearchContracts3.Migration.SystemFeatures.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Migration.SystemFeatures.Get.route) }
            Self.record("ElasticElasticsearchContracts3.Migration.SystemFeatures.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Migration.SystemFeatures.Run.route) }
            Self.record("ElasticElasticsearchContracts3.Cache.Clear.Query.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Cache.Clear.Query.route) }
            Self.record("ElasticElasticsearchContracts3.Cache.Clear.Index.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Cache.Clear.Index.route) }
            Self.record("ElasticElasticsearchContracts3.Clone.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Clone.Run.route) }
            Self.record("ElasticElasticsearchContracts3.Clone.Put.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Clone.Put.route) }
            Self.record("ElasticElasticsearchContracts3.DataStream.Stats.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.DataStream.Stats.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts3.DataStream.Stats.GetName.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.DataStream.Stats.GetName.route) }
            Self.record("ElasticElasticsearchContracts3.DataStream.Lifecycle.Get.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.DataStream.Lifecycle.Get.route) }
            Self.record("ElasticElasticsearchContracts3.DataStream.Lifecycle.Replace.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.DataStream.Lifecycle.Replace.route) }
            Self.record("ElasticElasticsearchContracts3.DataStream.Lifecycle.Delete.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.DataStream.Lifecycle.Delete.route) }
            Self.record("ElasticElasticsearchContracts3.DataStream.Options.Get.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.DataStream.Options.Get.route) }
            Self.record("ElasticElasticsearchContracts3.DataStream.Options.Replace.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.DataStream.Options.Replace.route) }
            Self.record("ElasticElasticsearchContracts3.DataStream.Options.Delete.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.DataStream.Options.Delete.route) }
            Self.record("ElasticElasticsearchContracts3.DataStream.Mappings.Get.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.DataStream.Mappings.Get.route) }
            Self.record("ElasticElasticsearchContracts3.DataStream.Mappings.Replace.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.DataStream.Mappings.Replace.route) }
            Self.record("ElasticElasticsearchContracts3.DataStream.Settings.Get.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.DataStream.Settings.Get.route) }
            Self.record("ElasticElasticsearchContracts3.DataStream.Settings.Replace.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.DataStream.Settings.Replace.route) }
            Self.record("ElasticElasticsearchContracts3.DataStream.Migrate.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.DataStream.Migrate.Run.route) }
            Self.record("ElasticElasticsearchContracts3.DataStream.Modify.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.DataStream.Modify.Run.route) }
            Self.record("ElasticElasticsearchContracts3.DataStream.Promote.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.DataStream.Promote.Run.route) }
            Self.record("ElasticElasticsearchContracts3.DataStream.GetName.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.DataStream.GetName.route) }
            Self.record("ElasticElasticsearchContracts3.DataStream.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.DataStream.Replace.route) }
            Self.record("ElasticElasticsearchContracts3.DataStream.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.DataStream.Delete.route) }
            Self.record("ElasticElasticsearchContracts3.DataStream.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.DataStream.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts3.CreateFrom.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.CreateFrom.Run.route) }
            Self.record("ElasticElasticsearchContracts3.CreateFrom.Put.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.CreateFrom.Put.route) }
            Self.record("ElasticElasticsearchContracts3.Alias.GetIndexName.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Alias.GetIndexName.route) }
            Self.record("ElasticElasticsearchContracts3.Alias.Post.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Alias.Post.route) }
            Self.record("ElasticElasticsearchContracts3.Alias.Replace.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Alias.Replace.route) }
            Self.record("ElasticElasticsearchContracts3.Alias.Delete.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Alias.Delete.route) }
            Self.record("ElasticElasticsearchContracts3.Alias.HeadIndex.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Alias.HeadIndex.route) }
            Self.record("ElasticElasticsearchContracts3.Alias.GetName.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Alias.GetName.route) }
            Self.record("ElasticElasticsearchContracts3.Alias.HeadName.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Alias.HeadName.route) }
            Self.record("ElasticElasticsearchContracts3.Alias.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Alias.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts3.Alias.GetIndexQuery.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Alias.GetIndexQuery.route) }
            Self.record("ElasticElasticsearchContracts3.Aliases.Post.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Aliases.Post.route) }
            Self.record("ElasticElasticsearchContracts3.Aliases.Replace.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Aliases.Replace.route) }
            Self.record("ElasticElasticsearchContracts3.Aliases.Delete.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Aliases.Delete.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("ElasticElasticsearchContracts3.Aliases.Create.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Aliases.Create.route) }
            Self.record("ElasticElasticsearchContracts3.IndexTemplate.SimulateIndex.Run.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts3.IndexTemplate.SimulateIndex.Run.route)
            }
            Self.record("ElasticElasticsearchContracts3.IndexTemplate.Simulate.Query.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.IndexTemplate.Simulate.Query.route) }
            Self.record("ElasticElasticsearchContracts3.IndexTemplate.Simulate.Name.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.IndexTemplate.Simulate.Name.route) }
            Self.record("ElasticElasticsearchContracts3.IndexTemplate.GetName.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.IndexTemplate.GetName.route) }
            Self.record("ElasticElasticsearchContracts3.IndexTemplate.Post.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.IndexTemplate.Post.route) }
            Self.record("ElasticElasticsearchContracts3.IndexTemplate.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.IndexTemplate.Replace.route) }
            Self.record("ElasticElasticsearchContracts3.IndexTemplate.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.IndexTemplate.Delete.route) }
            Self.record("ElasticElasticsearchContracts3.IndexTemplate.Head.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.IndexTemplate.Head.route) }
            Self.record("ElasticElasticsearchContracts3.IndexTemplate.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.IndexTemplate.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts3.Template.GetName.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Template.GetName.route) }
            Self.record("ElasticElasticsearchContracts3.Template.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Template.Run.route) }
            Self.record("ElasticElasticsearchContracts3.Template.Put.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Template.Put.route) }
            Self.record("ElasticElasticsearchContracts3.Template.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Template.Delete.route) }
            Self.record("ElasticElasticsearchContracts3.Template.Head.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Template.Head.route) }
            Self.record("ElasticElasticsearchContracts3.Template.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Template.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts3.Downsample.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Downsample.Run.route) }
            Self.record("ElasticElasticsearchContracts3.Lifecycle.Explain.Get.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Lifecycle.Explain.Get.route) }
            Self.record("ElasticElasticsearchContracts3.Lifecycle.Stats.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Lifecycle.Stats.Get.route) }
            Self.record("ElasticElasticsearchContracts3.FieldUsageStats.Get.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.FieldUsageStats.Get.route) }
            Self.record("ElasticElasticsearchContracts3.Flush.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Flush.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts3.Flush.Query.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Flush.Query.route) }
            Self.record("ElasticElasticsearchContracts3.Flush.GetIndex.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Flush.GetIndex.route) }
            Self.record("ElasticElasticsearchContracts3.Flush.Index.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Flush.Index.route) }
            Self.record("ElasticElasticsearchContracts3.Forcemerge.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Forcemerge.Run.route) }
            Self.record("ElasticElasticsearchContracts3.Mapping.Field.GetFields.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Mapping.Field.GetFields.route) }
            Self.record("ElasticElasticsearchContracts3.Mapping.Field.GetIndex.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Mapping.Field.GetIndex.route) }
            Self.record("ElasticElasticsearchContracts3.Mapping.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Mapping.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts3.Mapping.GetIndex.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Mapping.GetIndex.route) }
            Self.record("ElasticElasticsearchContracts3.Mapping.Create.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Mapping.Create.route) }
            Self.record("ElasticElasticsearchContracts3.Mapping.Replace.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Mapping.Replace.route) }
            Self.record("ElasticElasticsearchContracts3.Settings.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Settings.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts3.Settings.ReplaceQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Settings.ReplaceQuery.route) }
            Self.record("ElasticElasticsearchContracts3.Settings.GetIndexQuery.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Settings.GetIndexQuery.route) }
            Self.record("ElasticElasticsearchContracts3.Settings.ReplaceIndex.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Settings.ReplaceIndex.route) }
            Self.record("ElasticElasticsearchContracts3.Settings.GetIndexName.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Settings.GetIndexName.route) }
            Self.record("ElasticElasticsearchContracts3.Settings.GetName.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Settings.GetName.route) }
            Self.record("ElasticElasticsearchContracts3.Recovery.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Recovery.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts3.Recovery.GetIndex.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Recovery.GetIndex.route) }
            Self.record("ElasticElasticsearchContracts3.Refresh.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Refresh.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts3.Refresh.Query.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Refresh.Query.route) }
            Self.record("ElasticElasticsearchContracts3.Refresh.GetIndex.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Refresh.GetIndex.route) }
            Self.record("ElasticElasticsearchContracts3.Refresh.Index.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Refresh.Index.route) }
            Self.record("ElasticElasticsearchContracts3.ReloadSearchAnalyzers.Get.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.ReloadSearchAnalyzers.Get.route) }
            Self.record("ElasticElasticsearchContracts3.ReloadSearchAnalyzers.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.ReloadSearchAnalyzers.Run.route) }
            Self.record("ElasticElasticsearchContracts3.Resolve.Cluster.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Resolve.Cluster.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts3.Resolve.Cluster.GetName.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Resolve.Cluster.GetName.route) }
            Self.record("ElasticElasticsearchContracts3.Resolve.Index.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Resolve.Index.Get.route) }
            Self.record("ElasticElasticsearchContracts3.Resolve.Index.Update.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Resolve.Index.Update.route) }
            Self.record("ElasticElasticsearchContracts3.Rollover.AliasQuery.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Rollover.AliasQuery.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("ElasticElasticsearchContracts3.Rollover.AliasNewIndex.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Rollover.AliasNewIndex.route) }
            Self.record("ElasticElasticsearchContracts3.Segments.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Segments.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts3.Segments.GetIndex.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Segments.GetIndex.route) }
            Self.record("ElasticElasticsearchContracts3.ShardStores.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.ShardStores.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts3.ShardStores.GetIndex.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.ShardStores.GetIndex.route) }
            Self.record("ElasticElasticsearchContracts3.Shrink.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Shrink.Run.route) }
            Self.record("ElasticElasticsearchContracts3.Shrink.Put.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Shrink.Put.route) }
            Self.record("ElasticElasticsearchContracts3.Split.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Split.Run.route) }
            Self.record("ElasticElasticsearchContracts3.Split.Put.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Split.Put.route) }
            Self.record("ElasticElasticsearchContracts3.Stats.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Stats.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts3.Stats.GetMetric.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Stats.GetMetric.route) }
            Self.record("ElasticElasticsearchContracts3.Stats.GetIndexQuery.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Stats.GetIndexQuery.route) }
            Self.record("ElasticElasticsearchContracts3.Stats.GetIndexMetric.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Stats.GetIndexMetric.route) }
            Self.record("ElasticElasticsearchContracts3.Validate.Query.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Validate.Query.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts3.Validate.Query.Query.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts3.Validate.Query.Query.route) }
            Self.record("ElasticElasticsearchContracts3.Validate.Query.GetIndex.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Validate.Query.GetIndex.route) }
            Self.record("ElasticElasticsearchContracts3.Validate.Query.Index.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts3.Validate.Query.Index.route) }
        }
    }
#endif
