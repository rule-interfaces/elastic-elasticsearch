#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Elastic_Elasticsearch_Contracts_5
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Cache.Clear.Run.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Cache.Clear.Run.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start.Run.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start.Run.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Stop.Run.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Stop.Run.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Update.Create.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Update.Create.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.TrainedModels.ModelAliases.Replace.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.TrainedModels.ModelAliases.Replace.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.TrainedModels.ModelAliases.Delete.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.TrainedModels.ModelAliases.Delete.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.TrainedModels.Stats.GetModelId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.TrainedModels.Stats.GetModelId.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.TrainedModels.Stats.GetQuery.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.TrainedModels.Stats.GetQuery.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.TrainedModels.Definition.Replace.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.TrainedModels.Definition.Replace.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.TrainedModels.Vocabulary.Replace.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.TrainedModels.Vocabulary.Replace.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.TrainedModels.GetModelId.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.TrainedModels.GetModelId.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.TrainedModels.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.TrainedModels.Replace.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.TrainedModels.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.TrainedModels.Delete.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.TrainedModels.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.TrainedModels.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.TrainedModels.Infer.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.TrainedModels.Infer.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast.Run.route", expected: 4) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast.Run.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast.DeleteJobIdQuery.route", expected: 4) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast.DeleteJobIdQuery.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast.DeleteJobIdForecastId.route", expected: 4) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast.DeleteJobIdForecastId.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Upgrade.Stats.Get.route", expected: 5) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Upgrade.Stats.Get.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Upgrade.Run.route", expected: 5) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Upgrade.Run.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.GetJobIdSnapshotId.route", expected: 4) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.GetJobIdSnapshotId.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.UpdateJobIdSnapshotIdQuery.route", expected: 4) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.UpdateJobIdSnapshotIdQuery.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Delete.route", expected: 4) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Delete.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.GetJobIdQuery.route", expected: 4) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.GetJobIdQuery.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Create.route", expected: 4) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Create.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Revert.route", expected: 5) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Revert.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.UpdateJobIdSnapshotIdRequest.route", expected: 5) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.UpdateJobIdSnapshotIdRequest.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.EstimateModelMemory.Run.route", expected: 4) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.EstimateModelMemory.Run.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.GetJobIdTimestamp.route", expected: 4) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.GetJobIdTimestamp.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Update.route", expected: 4) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Update.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.GetJobIdQuery.route", expected: 4) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.GetJobIdQuery.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Create.route", expected: 4) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Create.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.GetJobIdCategoryId.route", expected: 4) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.GetJobIdCategoryId.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Update.route", expected: 4) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Update.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.GetJobIdQuery.route", expected: 4) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.GetJobIdQuery.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Create.route", expected: 4) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Create.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Get.route", expected: 4) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Get.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Create.route", expected: 4) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Create.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets.Get.route", expected: 4) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets.Get.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets.Create.route", expected: 4) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets.Create.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records.Get.route", expected: 4) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records.Get.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records.Create.route", expected: 4) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records.Create.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Stats.GetQuery.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Stats.GetQuery.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Stats.GetJobId.route", expected: 4) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Stats.GetJobId.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Close.route", expected: 4) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Close.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.GetJobId.route", expected: 4) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.GetJobId.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Replace.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Replace.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Delete.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Delete.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Flush.route", expected: 4) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Flush.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.GetQuery.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.GetQuery.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Open.route", expected: 4) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Open.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Data.route", expected: 4) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Data.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Reset.route", expected: 4) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Reset.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Update.route", expected: 4) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Update.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.Calendars.Events.Delete.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.Calendars.Events.Delete.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.Calendars.Events.Get.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.Calendars.Events.Get.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.Calendars.Events.Create.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.Calendars.Events.Create.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.Calendars.Jobs.Replace.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.Calendars.Jobs.Replace.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.Calendars.Jobs.Delete.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.Calendars.Jobs.Delete.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.Calendars.GetCalendarId.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.Calendars.GetCalendarId.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.Calendars.Post.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.Calendars.Post.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.Calendars.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.Calendars.Replace.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.Calendars.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.Calendars.Delete.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.Calendars.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.Calendars.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.Calendars.Create.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.Calendars.Create.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.GetRequest.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.GetRequest.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.Request.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.Request.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.GetId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.GetId.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.Id.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.Id.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Stats.GetQuery.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Stats.GetQuery.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Stats.GetId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Stats.GetId.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.GetRequest.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.GetRequest.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.Request.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.Request.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.GetId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.GetId.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.Id.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.Id.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.GetId.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.GetId.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Replace.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Delete.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.GetQuery.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.GetQuery.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Start.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Start.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Stop.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Stop.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Update.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Update.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.DataFrame.Evaluate.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.DataFrame.Evaluate.Run.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.Datafeeds.Stats.GetDatafeedId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.Datafeeds.Stats.GetDatafeedId.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.Datafeeds.Stats.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.Datafeeds.Stats.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.ListDatafeedId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.ListDatafeedId.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.DatafeedId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.DatafeedId.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.ListQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.ListQuery.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.Query.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.Query.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.Datafeeds.GetDatafeedId.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.Datafeeds.GetDatafeedId.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.Datafeeds.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.Datafeeds.Replace.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.Datafeeds.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.Datafeeds.Delete.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.Datafeeds.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.Datafeeds.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.Datafeeds.Start.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.Datafeeds.Start.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.Datafeeds.Stop.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.Datafeeds.Stop.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.Datafeeds.Update.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.Datafeeds.Update.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.DeleteExpiredData.DeleteJobId.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.DeleteExpiredData.DeleteJobId.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.DeleteExpiredData.DeleteQuery.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts5.Ml.DeleteExpiredData.DeleteQuery.route)
            }
            Self.record("ElasticElasticsearchContracts5.Ml.Filters.GetFilterId.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.Filters.GetFilterId.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.Filters.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.Filters.Replace.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("ElasticElasticsearchContracts5.Ml.Filters.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.Filters.Delete.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.Filters.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.Filters.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.Filters.Update.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.Filters.Update.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.Memory.Stats.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.Memory.Stats.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.Memory.Stats.GetNodeId.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.Memory.Stats.GetNodeId.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.Info.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.Info.Get.route) }
            Self.record("ElasticElasticsearchContracts5.Ml.SetUpgradeMode.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts5.Ml.SetUpgradeMode.Run.route) }
            Self.record("ElasticElasticsearchContracts5.Msearch.Template.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts5.Msearch.Template.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts5.Msearch.Template.Query.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts5.Msearch.Template.Query.route) }
            Self.record("ElasticElasticsearchContracts5.Msearch.Template.GetIndex.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts5.Msearch.Template.GetIndex.route) }
            Self.record("ElasticElasticsearchContracts5.Msearch.Template.Index.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts5.Msearch.Template.Index.route) }
            Self.record("ElasticElasticsearchContracts5.Msearch.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts5.Msearch.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts5.Msearch.Query.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts5.Msearch.Query.route) }
            Self.record("ElasticElasticsearchContracts5.Msearch.GetIndex.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts5.Msearch.GetIndex.route) }
            Self.record("ElasticElasticsearchContracts5.Msearch.Index.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts5.Msearch.Index.route) }
            Self.record("ElasticElasticsearchContracts5.Mtermvectors.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts5.Mtermvectors.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts5.Mtermvectors.Query.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts5.Mtermvectors.Query.route) }
            Self.record("ElasticElasticsearchContracts5.Mtermvectors.GetIndex.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts5.Mtermvectors.GetIndex.route) }
            Self.record("ElasticElasticsearchContracts5.Mtermvectors.Index.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts5.Mtermvectors.Index.route) }
        }
    }
#endif
