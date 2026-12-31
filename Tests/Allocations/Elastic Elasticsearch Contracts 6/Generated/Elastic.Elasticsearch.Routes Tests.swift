#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Elastic_Elasticsearch_Contracts_6
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("ElasticElasticsearchContracts6.Nodes.RepositoriesMetering.Delete.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts6.Nodes.RepositoriesMetering.Delete.route)
            }
            Self.record("ElasticElasticsearchContracts6.Nodes.RepositoriesMetering.Get.route", expected: 4) { Benchmark.consume(ElasticElasticsearchContracts6.Nodes.RepositoriesMetering.Get.route) }
            Self.record("ElasticElasticsearchContracts6.Nodes.HotThreads.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.Nodes.HotThreads.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts6.Nodes.HotThreads.GetNodeId.route", expected: 4) { Benchmark.consume(ElasticElasticsearchContracts6.Nodes.HotThreads.GetNodeId.route) }
            Self.record("ElasticElasticsearchContracts6.Nodes.ReloadSecureSettings.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts6.Nodes.ReloadSecureSettings.Run.route) }
            Self.record("ElasticElasticsearchContracts6.Nodes.Stats.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.Nodes.Stats.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts6.Nodes.Stats.GetNodeIdQuery.route", expected: 4) { Benchmark.consume(ElasticElasticsearchContracts6.Nodes.Stats.GetNodeIdQuery.route) }
            Self.record("ElasticElasticsearchContracts6.Nodes.Stats.GetMetricQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.Nodes.Stats.GetMetricQuery.route) }
            Self.record("ElasticElasticsearchContracts6.Nodes.Stats.GetNodeIdMetricQuery.route", expected: 4) {
                Benchmark.consume(ElasticElasticsearchContracts6.Nodes.Stats.GetNodeIdMetricQuery.route)
            }
            Self.record("ElasticElasticsearchContracts6.Nodes.Stats.GetMetricIndexMetric.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts6.Nodes.Stats.GetMetricIndexMetric.route)
            }
            Self.record("ElasticElasticsearchContracts6.Nodes.Stats.GetNodeIdMetricIndexMetric.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts6.Nodes.Stats.GetNodeIdMetricIndexMetric.route)
            }
            Self.record("ElasticElasticsearchContracts6.Nodes.Usage.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.Nodes.Usage.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts6.Nodes.Usage.GetNodeIdQuery.route", expected: 4) { Benchmark.consume(ElasticElasticsearchContracts6.Nodes.Usage.GetNodeIdQuery.route) }
            Self.record("ElasticElasticsearchContracts6.Nodes.Usage.GetMetric.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.Nodes.Usage.GetMetric.route) }
            Self.record("ElasticElasticsearchContracts6.Nodes.Usage.GetNodeIdMetric.route", expected: 4) { Benchmark.consume(ElasticElasticsearchContracts6.Nodes.Usage.GetNodeIdMetric.route) }
            Self.record("ElasticElasticsearchContracts6.Nodes.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.Nodes.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts6.Nodes.GetNodeIdQuery.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts6.Nodes.GetNodeIdQuery.route) }
            Self.record("ElasticElasticsearchContracts6.Nodes.GetMetric.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts6.Nodes.GetMetric.route) }
            Self.record("ElasticElasticsearchContracts6.Nodes.GetNodeIdMetric.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts6.Nodes.GetNodeIdMetric.route) }
            Self.record("ElasticElasticsearchContracts6.Nodes.ReloadSecureSettingsNodeId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts6.Nodes.ReloadSecureSettingsNodeId.route)
            }
            Self.record("ElasticElasticsearchContracts6.Prometheus.Api.V1.Label.Values.GetName.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts6.Prometheus.Api.V1.Label.Values.GetName.route)
            }
            Self.record("ElasticElasticsearchContracts6.Prometheus.Api.V1.Label.Values.GetIndex.route", expected: 4) {
                Benchmark.consume(ElasticElasticsearchContracts6.Prometheus.Api.V1.Label.Values.GetIndex.route)
            }
            Self.record("ElasticElasticsearchContracts6.Prometheus.Api.V1.Labels.GetQuery.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts6.Prometheus.Api.V1.Labels.GetQuery.route)
            }
            Self.record("ElasticElasticsearchContracts6.Prometheus.Api.V1.Labels.Query.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.Prometheus.Api.V1.Labels.Query.route) }
            Self.record("ElasticElasticsearchContracts6.Prometheus.Api.V1.Labels.GetIndex.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts6.Prometheus.Api.V1.Labels.GetIndex.route)
            }
            Self.record("ElasticElasticsearchContracts6.Prometheus.Api.V1.Labels.Index.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts6.Prometheus.Api.V1.Labels.Index.route) }
            Self.record("ElasticElasticsearchContracts6.Prometheus.Api.V1.Metadata.GetQuery.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts6.Prometheus.Api.V1.Metadata.GetQuery.route)
            }
            Self.record("ElasticElasticsearchContracts6.Prometheus.Api.V1.Metadata.GetIndex.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts6.Prometheus.Api.V1.Metadata.GetIndex.route)
            }
            Self.record("ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.GetQuery.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.GetQuery.route)
            }
            Self.record("ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.Query.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.Query.route) }
            Self.record("ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.GetIndex.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.GetIndex.route)
            }
            Self.record("ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.Index.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.Index.route) }
            Self.record("ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryExemplars.GetQuery.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryExemplars.GetQuery.route)
            }
            Self.record("ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryExemplars.Query.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryExemplars.Query.route)
            }
            Self.record("ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryExemplars.GetIndex.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryExemplars.GetIndex.route)
            }
            Self.record("ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryExemplars.Index.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryExemplars.Index.route)
            }
            Self.record("ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryRange.GetQuery.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryRange.GetQuery.route)
            }
            Self.record("ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryRange.Query.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryRange.Query.route)
            }
            Self.record("ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryRange.GetIndex.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryRange.GetIndex.route)
            }
            Self.record("ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryRange.Index.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryRange.Index.route)
            }
            Self.record("ElasticElasticsearchContracts6.Prometheus.Api.V1.Write.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.Prometheus.Api.V1.Write.Run.route) }
            Self.record("ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.GetQuery.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.GetQuery.route)
            }
            Self.record("ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.Query.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.Query.route) }
            Self.record("ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.GetIndex.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.GetIndex.route)
            }
            Self.record("ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.Index.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.Index.route) }
            Self.record("ElasticElasticsearchContracts6.Prometheus.Api.V1.Status.Buildinfo.Get.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts6.Prometheus.Api.V1.Status.Buildinfo.Get.route)
            }
            Self.record("ElasticElasticsearchContracts6.Prometheus.Api.V1.Status.Buildinfo.GetIndex.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts6.Prometheus.Api.V1.Status.Buildinfo.GetIndex.route)
            }
            Self.record("ElasticElasticsearchContracts6.Prometheus.Metrics.Api.V1.Write.DatasetRequest.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts6.Prometheus.Metrics.Api.V1.Write.DatasetRequest.route)
            }
            Self.record("ElasticElasticsearchContracts6.Prometheus.Metrics.Api.V1.Write.DatasetNamespace.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts6.Prometheus.Metrics.Api.V1.Write.DatasetNamespace.route)
            }
            Self.record("ElasticElasticsearchContracts6.QueryRules.Rule.Get.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts6.QueryRules.Rule.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("ElasticElasticsearchContracts6.QueryRules.Rule.Replace.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts6.QueryRules.Rule.Replace.route) }
            Self.record("ElasticElasticsearchContracts6.QueryRules.Rule.Delete.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts6.QueryRules.Rule.Delete.route) }
            Self.record("ElasticElasticsearchContracts6.QueryRules.GetRulesetId.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.QueryRules.GetRulesetId.route) }
            Self.record("ElasticElasticsearchContracts6.QueryRules.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.QueryRules.Replace.route) }
            Self.record("ElasticElasticsearchContracts6.QueryRules.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.QueryRules.Delete.route) }
            Self.record("ElasticElasticsearchContracts6.QueryRules.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.QueryRules.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts6.QueryRules.Test.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts6.QueryRules.Test.route) }
            Self.record("ElasticElasticsearchContracts6.RankEval.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.RankEval.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts6.RankEval.Query.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.RankEval.Query.route) }
            Self.record("ElasticElasticsearchContracts6.RankEval.GetIndex.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts6.RankEval.GetIndex.route) }
            Self.record("ElasticElasticsearchContracts6.RankEval.Index.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts6.RankEval.Index.route) }
            Self.record("ElasticElasticsearchContracts6.Render.Template.GetRequest.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.Render.Template.GetRequest.route) }
            Self.record("ElasticElasticsearchContracts6.Render.Template.Request.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.Render.Template.Request.route) }
            Self.record("ElasticElasticsearchContracts6.Render.Template.GetId.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.Render.Template.GetId.route) }
            Self.record("ElasticElasticsearchContracts6.Render.Template.Id.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.Render.Template.Id.route) }
            Self.record("ElasticElasticsearchContracts6.Rollup.Job.GetId.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.Rollup.Job.GetId.route) }
            Self.record("ElasticElasticsearchContracts6.Rollup.Job.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.Rollup.Job.Replace.route) }
            Self.record("ElasticElasticsearchContracts6.Rollup.Job.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.Rollup.Job.Delete.route) }
            Self.record("ElasticElasticsearchContracts6.Rollup.Job.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.Rollup.Job.Get.route) }
            Self.record("ElasticElasticsearchContracts6.Rollup.Job.Start.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts6.Rollup.Job.Start.route) }
            Self.record("ElasticElasticsearchContracts6.Rollup.Job.Stop.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts6.Rollup.Job.Stop.route) }
            Self.record("ElasticElasticsearchContracts6.Rollup.Data.GetId.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.Rollup.Data.GetId.route) }
            Self.record("ElasticElasticsearchContracts6.Rollup.Data.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.Rollup.Data.Get.route) }
            Self.record("ElasticElasticsearchContracts6.Rollup.Data.GetIndex.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts6.Rollup.Data.GetIndex.route) }
            Self.record("ElasticElasticsearchContracts6.RollupSearch.Get.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts6.RollupSearch.Get.route) }
            Self.record("ElasticElasticsearchContracts6.RollupSearch.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts6.RollupSearch.Run.route) }
            Self.record("ElasticElasticsearchContracts6.Application.SearchApplication.Search.Get.route", expected: 4) {
                Benchmark.consume(ElasticElasticsearchContracts6.Application.SearchApplication.Search.Get.route)
            }
            Self.record("ElasticElasticsearchContracts6.Application.SearchApplication.Search.Run.route", expected: 4) {
                Benchmark.consume(ElasticElasticsearchContracts6.Application.SearchApplication.Search.Run.route)
            }
            Self.record("ElasticElasticsearchContracts6.Application.SearchApplication.GetName.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts6.Application.SearchApplication.GetName.route)
            }
            Self.record("ElasticElasticsearchContracts6.Application.SearchApplication.Replace.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts6.Application.SearchApplication.Replace.route)
            }
            Self.record("ElasticElasticsearchContracts6.Application.SearchApplication.Delete.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts6.Application.SearchApplication.Delete.route)
            }
            Self.record("ElasticElasticsearchContracts6.Application.SearchApplication.GetQuery.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts6.Application.SearchApplication.GetQuery.route)
            }
            Self.record("ElasticElasticsearchContracts6.Application.SearchApplication.RenderQuery.route", expected: 4) {
                Benchmark.consume(ElasticElasticsearchContracts6.Application.SearchApplication.RenderQuery.route)
            }
            Self.record("ElasticElasticsearchContracts6.Application.Analytics.Event.Update.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts6.Application.Analytics.Event.Update.route)
            }
            Self.record("ElasticElasticsearchContracts6.Application.Analytics.GetName.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.Application.Analytics.GetName.route) }
            Self.record("ElasticElasticsearchContracts6.Application.Analytics.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.Application.Analytics.Replace.route) }
            Self.record("ElasticElasticsearchContracts6.Application.Analytics.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.Application.Analytics.Delete.route) }
            Self.record("ElasticElasticsearchContracts6.Application.Analytics.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.Application.Analytics.Get.route) }
            Self.record("ElasticElasticsearchContracts6.Mvt.Get.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts6.Mvt.Get.route) }
            Self.record("ElasticElasticsearchContracts6.Mvt.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.Mvt.Run.route) }
            Self.record("ElasticElasticsearchContracts6.Mvt.Get.reply", expected: 1) { Benchmark.consume(ElasticElasticsearchContracts6.Mvt.Get.reply) }
            Self.record("ElasticElasticsearchContracts6.Mvt.Run.reply", expected: 1) { Benchmark.consume(ElasticElasticsearchContracts6.Mvt.Run.reply) }
            Self.record("ElasticElasticsearchContracts6.SearchShards.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.SearchShards.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts6.SearchShards.Query.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.SearchShards.Query.route) }
            Self.record("ElasticElasticsearchContracts6.SearchShards.GetIndex.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts6.SearchShards.GetIndex.route) }
            Self.record("ElasticElasticsearchContracts6.SearchShards.Index.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts6.SearchShards.Index.route) }
            Self.record("ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Stats.Get.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Stats.Get.route)
            }
            Self.record("ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Stats.GetNodeId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Stats.GetNodeId.route)
            }
            Self.record("ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Clear.Query.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Clear.Query.route)
            }
            Self.record("ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Clear.Index.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Clear.Index.route)
            }
        }

        @Test
        func `Routes 3`() {
            Self.record("ElasticElasticsearchContracts6.SearchableSnapshots.Stats.GetQuery.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts6.SearchableSnapshots.Stats.GetQuery.route)
            }
            Self.record("ElasticElasticsearchContracts6.SearchableSnapshots.Stats.GetIndex.route", expected: 4) {
                Benchmark.consume(ElasticElasticsearchContracts6.SearchableSnapshots.Stats.GetIndex.route)
            }
            Self.record("ElasticElasticsearchContracts6.Snapshot.Clone.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts6.Snapshot.Clone.Run.route) }
            Self.record("ElasticElasticsearchContracts6.Snapshot.Status.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.Snapshot.Status.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts6.Snapshot.Status.GetRepositoryQuery.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts6.Snapshot.Status.GetRepositoryQuery.route)
            }
            Self.record("ElasticElasticsearchContracts6.Snapshot.Status.GetRepositorySnapshot.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts6.Snapshot.Status.GetRepositorySnapshot.route)
            }
            Self.record("ElasticElasticsearchContracts6.Snapshot.Mount.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts6.Snapshot.Mount.route) }
            Self.record("ElasticElasticsearchContracts6.Snapshot.Cleanup.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts6.Snapshot.Cleanup.route) }
            Self.record("ElasticElasticsearchContracts6.Snapshot.GetRepositorySnapshot.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts6.Snapshot.GetRepositorySnapshot.route) }
            Self.record("ElasticElasticsearchContracts6.Snapshot.PostRepositorySnapshot.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts6.Snapshot.PostRepositorySnapshot.route)
            }
            Self.record("ElasticElasticsearchContracts6.Snapshot.ReplaceRepositorySnapshot.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts6.Snapshot.ReplaceRepositorySnapshot.route)
            }
            Self.record("ElasticElasticsearchContracts6.Snapshot.DeleteRepositorySnapshot.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts6.Snapshot.DeleteRepositorySnapshot.route)
            }
            Self.record("ElasticElasticsearchContracts6.Snapshot.GetRepositoryQuery.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts6.Snapshot.GetRepositoryQuery.route) }
            Self.record("ElasticElasticsearchContracts6.Snapshot.PostRepositoryQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.Snapshot.PostRepositoryQuery.route) }
            Self.record("ElasticElasticsearchContracts6.Snapshot.ReplaceRepositoryQuery.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts6.Snapshot.ReplaceRepositoryQuery.route)
            }
            Self.record("ElasticElasticsearchContracts6.Snapshot.DeleteRepositoryQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.Snapshot.DeleteRepositoryQuery.route) }
            Self.record("ElasticElasticsearchContracts6.Snapshot.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts6.Snapshot.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts6.Snapshot.Analyze.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts6.Snapshot.Analyze.route) }
            Self.record("ElasticElasticsearchContracts6.Snapshot.VerifyIntegrity.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts6.Snapshot.VerifyIntegrity.route) }
            Self.record("ElasticElasticsearchContracts6.Snapshot.Restore.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts6.Snapshot.Restore.route) }
            Self.record("ElasticElasticsearchContracts6.Snapshot.Verify.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts6.Snapshot.Verify.route) }
        }
    }
#endif
