#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Elastic_Elasticsearch_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("ElasticElasticsearchContracts1.AsyncSearch.Status.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.AsyncSearch.Status.Get.route) }
            Self.record("ElasticElasticsearchContracts1.AsyncSearch.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.AsyncSearch.Get.route) }
            Self.record("ElasticElasticsearchContracts1.AsyncSearch.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.AsyncSearch.Delete.route) }
            Self.record("ElasticElasticsearchContracts1.AsyncSearch.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.AsyncSearch.Run.route) }
            Self.record("ElasticElasticsearchContracts1.Bulk.Query.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Bulk.Query.route) }
            Self.record("ElasticElasticsearchContracts1.Bulk.PutQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Bulk.PutQuery.route) }
            Self.record("ElasticElasticsearchContracts1.Bulk.Index.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts1.Bulk.Index.route) }
            Self.record("ElasticElasticsearchContracts1.Bulk.PutIndex.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts1.Bulk.PutIndex.route) }
            Self.record("ElasticElasticsearchContracts1.Reindex.Cancel.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts1.Reindex.Cancel.route) }
            Self.record("ElasticElasticsearchContracts1.Reindex.GetTaskId.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Reindex.GetTaskId.route) }
            Self.record("ElasticElasticsearchContracts1.Reindex.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Reindex.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts1.Reindex.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Reindex.Run.route) }
            Self.record("ElasticElasticsearchContracts1.Reindex.Rethrottle.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts1.Reindex.Rethrottle.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.Aliases.ListQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Aliases.ListQuery.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.Aliases.ListName.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Aliases.ListName.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.Allocation.ListQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Allocation.ListQuery.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.Allocation.ListNodeId.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Allocation.ListNodeId.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.CircuitBreaker.ListQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.CircuitBreaker.ListQuery.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.CircuitBreaker.ListCircuitBreakerPatterns.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts1.Cat.CircuitBreaker.ListCircuitBreakerPatterns.route)
            }
            Self.record("ElasticElasticsearchContracts1.Cat.ComponentTemplates.ListQuery.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts1.Cat.ComponentTemplates.ListQuery.route)
            }
            Self.record("ElasticElasticsearchContracts1.Cat.ComponentTemplates.ListName.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts1.Cat.ComponentTemplates.ListName.route)
            }
            Self.record("ElasticElasticsearchContracts1.Cat.Count.ListQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Count.ListQuery.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.Count.Query.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Count.Query.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.Count.ListIndex.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Count.ListIndex.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.Count.Index.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Count.Index.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.Fielddata.ListQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Fielddata.ListQuery.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.Fielddata.ListFields.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Fielddata.ListFields.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.Health.List.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Health.List.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.Indices.ListQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Indices.ListQuery.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.Indices.ListIndex.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Indices.ListIndex.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.Master.List.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Master.List.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.ListQuery.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.ListQuery.route)
            }
            Self.record("ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.ListId.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.ListId.route)
            }
            Self.record("ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.ListQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.ListQuery.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.ListDatafeedId.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.ListDatafeedId.route)
            }
            Self.record("ElasticElasticsearchContracts1.Cat.Ml.AnomalyDetectors.ListQuery.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts1.Cat.Ml.AnomalyDetectors.ListQuery.route)
            }
            Self.record("ElasticElasticsearchContracts1.Cat.Ml.AnomalyDetectors.ListJobId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts1.Cat.Ml.AnomalyDetectors.ListJobId.route)
            }
            Self.record("ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.ListQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.ListQuery.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.ListModelId.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.ListModelId.route)
            }
            Self.record("ElasticElasticsearchContracts1.Cat.Nodeattrs.List.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Nodeattrs.List.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.Nodes.List.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Nodes.List.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.PendingTasks.List.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.PendingTasks.List.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.Plugins.List.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Plugins.List.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.Recovery.ListQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Recovery.ListQuery.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.Recovery.ListIndex.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Recovery.ListIndex.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.Repositories.List.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Repositories.List.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.Segments.ListQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Segments.ListQuery.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.Segments.ListIndex.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Segments.ListIndex.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.Shards.ListQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Shards.ListQuery.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.Shards.ListIndex.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Shards.ListIndex.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("ElasticElasticsearchContracts1.Cat.Snapshots.ListQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Snapshots.ListQuery.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.Snapshots.ListRepository.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Snapshots.ListRepository.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.Tasks.List.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Tasks.List.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.Templates.ListQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Templates.ListQuery.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.Templates.ListName.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Templates.ListName.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.ThreadPool.ListQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.ThreadPool.ListQuery.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.ThreadPool.ListThreadPoolPatterns.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts1.Cat.ThreadPool.ListThreadPoolPatterns.route)
            }
            Self.record("ElasticElasticsearchContracts1.Cat.Transforms.ListQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Transforms.ListQuery.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.Transforms.ListTransformId.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Transforms.ListTransformId.route) }
            Self.record("ElasticElasticsearchContracts1.Cat.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cat.Get.route) }
            Self.record("ElasticElasticsearchContracts1.Ccr.AutoFollow.GetName.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Ccr.AutoFollow.GetName.route) }
            Self.record("ElasticElasticsearchContracts1.Ccr.AutoFollow.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Ccr.AutoFollow.Replace.route) }
            Self.record("ElasticElasticsearchContracts1.Ccr.AutoFollow.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Ccr.AutoFollow.Delete.route) }
            Self.record("ElasticElasticsearchContracts1.Ccr.AutoFollow.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Ccr.AutoFollow.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts1.Ccr.AutoFollow.Pause.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts1.Ccr.AutoFollow.Pause.route) }
            Self.record("ElasticElasticsearchContracts1.Ccr.AutoFollow.Resume.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts1.Ccr.AutoFollow.Resume.route) }
            Self.record("ElasticElasticsearchContracts1.Ccr.Follow.Replace.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts1.Ccr.Follow.Replace.route) }
            Self.record("ElasticElasticsearchContracts1.Ccr.Info.Get.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts1.Ccr.Info.Get.route) }
            Self.record("ElasticElasticsearchContracts1.Ccr.Stats.GetIndex.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts1.Ccr.Stats.GetIndex.route) }
            Self.record("ElasticElasticsearchContracts1.Ccr.Stats.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Ccr.Stats.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts1.Ccr.ForgetFollower.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts1.Ccr.ForgetFollower.Run.route) }
            Self.record("ElasticElasticsearchContracts1.Ccr.PauseFollow.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts1.Ccr.PauseFollow.Run.route) }
            Self.record("ElasticElasticsearchContracts1.Ccr.ResumeFollow.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts1.Ccr.ResumeFollow.Run.route) }
            Self.record("ElasticElasticsearchContracts1.Ccr.Unfollow.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts1.Ccr.Unfollow.Run.route) }
            Self.record("ElasticElasticsearchContracts1.Search.Scroll.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Search.Scroll.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts1.Search.Scroll.Query.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Search.Scroll.Query.route) }
            Self.record("ElasticElasticsearchContracts1.Search.Scroll.DeleteRequest.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Search.Scroll.DeleteRequest.route) }
            Self.record("ElasticElasticsearchContracts1.Search.Scroll.GetScrollId.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Search.Scroll.GetScrollId.route) }
            Self.record("ElasticElasticsearchContracts1.Search.Scroll.ScrollId.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Search.Scroll.ScrollId.route) }
            Self.record("ElasticElasticsearchContracts1.Search.Scroll.DeleteScrollId.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Search.Scroll.DeleteScrollId.route) }
            Self.record("ElasticElasticsearchContracts1.Search.Template.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Search.Template.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts1.Search.Template.Query.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Search.Template.Query.route) }
            Self.record("ElasticElasticsearchContracts1.Search.Template.GetIndex.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts1.Search.Template.GetIndex.route) }
            Self.record("ElasticElasticsearchContracts1.Search.Template.Index.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts1.Search.Template.Index.route) }
            Self.record("ElasticElasticsearchContracts1.Search.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Search.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts1.Search.Query.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Search.Query.route) }
            Self.record("ElasticElasticsearchContracts1.Search.GetIndex.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts1.Search.GetIndex.route) }
            Self.record("ElasticElasticsearchContracts1.Search.Index.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts1.Search.Index.route) }
            Self.record("ElasticElasticsearchContracts1.Pit.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Pit.Delete.route) }
            Self.record("ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Get.route) }
            Self.record("ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Run.route) }
            Self.record("ElasticElasticsearchContracts1.Cluster.VotingConfigExclusions.Create.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts1.Cluster.VotingConfigExclusions.Create.route)
            }
            Self.record("ElasticElasticsearchContracts1.Cluster.VotingConfigExclusions.Delete.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts1.Cluster.VotingConfigExclusions.Delete.route)
            }
            Self.record("ElasticElasticsearchContracts1.Cluster.Settings.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cluster.Settings.Get.route) }
            Self.record("ElasticElasticsearchContracts1.Cluster.Settings.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cluster.Settings.Replace.route) }
            Self.record("ElasticElasticsearchContracts1.Cluster.Health.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cluster.Health.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts1.Cluster.Health.GetIndex.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cluster.Health.GetIndex.route) }
            Self.record("ElasticElasticsearchContracts1.Cluster.PendingTasks.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cluster.PendingTasks.Get.route) }
            Self.record("ElasticElasticsearchContracts1.Cluster.Reroute.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cluster.Reroute.Run.route) }
            Self.record("ElasticElasticsearchContracts1.Cluster.State.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cluster.State.GetQuery.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("ElasticElasticsearchContracts1.Cluster.State.GetMetricQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cluster.State.GetMetricQuery.route) }
            Self.record("ElasticElasticsearchContracts1.Cluster.State.GetMetricIndex.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cluster.State.GetMetricIndex.route) }
            Self.record("ElasticElasticsearchContracts1.Cluster.Stats.Nodes.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cluster.Stats.Nodes.Get.route) }
            Self.record("ElasticElasticsearchContracts1.Cluster.Stats.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Cluster.Stats.Get.route) }
            Self.record("ElasticElasticsearchContracts1.ComponentTemplate.GetName.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.ComponentTemplate.GetName.route) }
            Self.record("ElasticElasticsearchContracts1.ComponentTemplate.Post.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.ComponentTemplate.Post.route) }
            Self.record("ElasticElasticsearchContracts1.ComponentTemplate.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.ComponentTemplate.Replace.route) }
            Self.record("ElasticElasticsearchContracts1.ComponentTemplate.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.ComponentTemplate.Delete.route) }
            Self.record("ElasticElasticsearchContracts1.ComponentTemplate.Head.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.ComponentTemplate.Head.route) }
            Self.record("ElasticElasticsearchContracts1.ComponentTemplate.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.ComponentTemplate.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts1.Info.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts1.Info.Get.route) }
        }
    }
#endif
