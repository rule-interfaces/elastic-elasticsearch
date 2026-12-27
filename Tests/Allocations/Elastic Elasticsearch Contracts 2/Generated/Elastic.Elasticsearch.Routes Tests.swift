#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Elastic_Elasticsearch_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("ElasticElasticsearchContracts2.Remote.Info.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Remote.Info.Get.route) }
            Self.record("ElasticElasticsearchContracts2.Connector.CheckIn.Replace.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Connector.CheckIn.Replace.route) }
            Self.record("ElasticElasticsearchContracts2.Connector.SyncJob.Cancel.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Connector.SyncJob.Cancel.Run.route) }
            Self.record("ElasticElasticsearchContracts2.Connector.SyncJob.CheckIn.Replace.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts2.Connector.SyncJob.CheckIn.Replace.route)
            }
            Self.record("ElasticElasticsearchContracts2.Connector.SyncJob.Claim.Replace.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts2.Connector.SyncJob.Claim.Replace.route)
            }
            Self.record("ElasticElasticsearchContracts2.Connector.SyncJob.Error.Replace.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts2.Connector.SyncJob.Error.Replace.route)
            }
            Self.record("ElasticElasticsearchContracts2.Connector.SyncJob.Stats.Replace.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts2.Connector.SyncJob.Stats.Replace.route)
            }
            Self.record("ElasticElasticsearchContracts2.Connector.SyncJob.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Connector.SyncJob.Get.route) }
            Self.record("ElasticElasticsearchContracts2.Connector.SyncJob.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Connector.SyncJob.Delete.route) }
            Self.record("ElasticElasticsearchContracts2.Connector.SyncJob.List.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Connector.SyncJob.List.route) }
            Self.record("ElasticElasticsearchContracts2.Connector.SyncJob.Create.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Connector.SyncJob.Create.route) }
            Self.record("ElasticElasticsearchContracts2.Connector.Filtering.Activate.Run.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts2.Connector.Filtering.Activate.Run.route)
            }
            Self.record("ElasticElasticsearchContracts2.Connector.Filtering.Validation.Replace.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts2.Connector.Filtering.Validation.Replace.route)
            }
            Self.record("ElasticElasticsearchContracts2.Connector.Filtering.Replace.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Connector.Filtering.Replace.route) }
            Self.record("ElasticElasticsearchContracts2.Connector.ApiKeyId.Replace.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Connector.ApiKeyId.Replace.route) }
            Self.record("ElasticElasticsearchContracts2.Connector.Configuration.Replace.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts2.Connector.Configuration.Replace.route)
            }
            Self.record("ElasticElasticsearchContracts2.Connector.Error.Replace.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Connector.Error.Replace.route) }
            Self.record("ElasticElasticsearchContracts2.Connector.Features.Replace.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Connector.Features.Replace.route) }
            Self.record("ElasticElasticsearchContracts2.Connector.IndexName.Replace.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Connector.IndexName.Replace.route) }
            Self.record("ElasticElasticsearchContracts2.Connector.Name.Replace.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Connector.Name.Replace.route) }
            Self.record("ElasticElasticsearchContracts2.Connector.Native.Replace.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Connector.Native.Replace.route) }
            Self.record("ElasticElasticsearchContracts2.Connector.Pipeline.Replace.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Connector.Pipeline.Replace.route) }
            Self.record("ElasticElasticsearchContracts2.Connector.Scheduling.Replace.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Connector.Scheduling.Replace.route) }
            Self.record("ElasticElasticsearchContracts2.Connector.ServiceType.Replace.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Connector.ServiceType.Replace.route) }
            Self.record("ElasticElasticsearchContracts2.Connector.Status.Replace.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Connector.Status.Replace.route) }
            Self.record("ElasticElasticsearchContracts2.Connector.Get.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Connector.Get.route) }
            Self.record("ElasticElasticsearchContracts2.Connector.ReplaceConnectorId.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Connector.ReplaceConnectorId.route) }
            Self.record("ElasticElasticsearchContracts2.Connector.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Connector.Delete.route) }
            Self.record("ElasticElasticsearchContracts2.Connector.List.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Connector.List.route) }
            Self.record("ElasticElasticsearchContracts2.Connector.Create.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Connector.Create.route) }
            Self.record("ElasticElasticsearchContracts2.Connector.ReplaceRequest.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Connector.ReplaceRequest.route) }
            Self.record("ElasticElasticsearchContracts2.Count.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Count.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts2.Count.Query.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Count.Query.route) }
            Self.record("ElasticElasticsearchContracts2.Count.GetIndex.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Count.GetIndex.route) }
            Self.record("ElasticElasticsearchContracts2.Count.Index.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Count.Index.route) }
            Self.record("ElasticElasticsearchContracts2.Create.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Create.Run.route) }
            Self.record("ElasticElasticsearchContracts2.Create.Put.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Create.Put.route) }
            Self.record("ElasticElasticsearchContracts2.Dangling.Update.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Dangling.Update.route) }
            Self.record("ElasticElasticsearchContracts2.Dangling.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Dangling.Delete.route) }
            Self.record("ElasticElasticsearchContracts2.Dangling.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Dangling.Get.route) }
            Self.record("ElasticElasticsearchContracts2.Doc.Get.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Doc.Get.route) }
            Self.record("ElasticElasticsearchContracts2.Doc.Post.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Doc.Post.route) }
            Self.record("ElasticElasticsearchContracts2.Doc.Replace.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Doc.Replace.route) }
            Self.record("ElasticElasticsearchContracts2.Doc.Delete.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Doc.Delete.route) }
            Self.record("ElasticElasticsearchContracts2.Doc.Head.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Doc.Head.route) }
            Self.record("ElasticElasticsearchContracts2.Doc.Create.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Doc.Create.route) }
            Self.record("ElasticElasticsearchContracts2.DeleteByQuery.Rethrottle.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.DeleteByQuery.Rethrottle.route) }
            Self.record("ElasticElasticsearchContracts2.Scripts.Painless.Execute.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Scripts.Painless.Execute.Get.route) }
            Self.record("ElasticElasticsearchContracts2.Scripts.Painless.Execute.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Scripts.Painless.Execute.Run.route) }
            Self.record("ElasticElasticsearchContracts2.Scripts.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Scripts.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("ElasticElasticsearchContracts2.Scripts.PostIdQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Scripts.PostIdQuery.route) }
            Self.record("ElasticElasticsearchContracts2.Scripts.ReplaceIdQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Scripts.ReplaceIdQuery.route) }
            Self.record("ElasticElasticsearchContracts2.Scripts.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Scripts.Delete.route) }
            Self.record("ElasticElasticsearchContracts2.Scripts.PostIdContext.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Scripts.PostIdContext.route) }
            Self.record("ElasticElasticsearchContracts2.Scripts.ReplaceIdContext.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Scripts.ReplaceIdContext.route) }
            Self.record("ElasticElasticsearchContracts2.Encryption.Reset.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Encryption.Reset.Run.route) }
            Self.record("ElasticElasticsearchContracts2.Enrich.Policy.Execute.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Enrich.Policy.Execute.Run.route) }
            Self.record("ElasticElasticsearchContracts2.Enrich.Policy.GetName.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Enrich.Policy.GetName.route) }
            Self.record("ElasticElasticsearchContracts2.Enrich.Policy.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Enrich.Policy.Replace.route) }
            Self.record("ElasticElasticsearchContracts2.Enrich.Policy.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Enrich.Policy.Delete.route) }
            Self.record("ElasticElasticsearchContracts2.Enrich.Policy.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Enrich.Policy.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts2.Enrich.Stats.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Enrich.Stats.Get.route) }
            Self.record("ElasticElasticsearchContracts2.Eql.Search.Status.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Eql.Search.Status.Get.route) }
            Self.record("ElasticElasticsearchContracts2.Eql.Search.GetId.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Eql.Search.GetId.route) }
            Self.record("ElasticElasticsearchContracts2.Eql.Search.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Eql.Search.Delete.route) }
            Self.record("ElasticElasticsearchContracts2.Eql.Search.GetIndex.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Eql.Search.GetIndex.route) }
            Self.record("ElasticElasticsearchContracts2.Eql.Search.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Eql.Search.Run.route) }
            Self.record("ElasticElasticsearchContracts2.Query.Async.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Query.Async.Run.route) }
            Self.record("ElasticElasticsearchContracts2.Query.Async.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Query.Async.Get.route) }
            Self.record("ElasticElasticsearchContracts2.Query.Async.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Query.Async.Delete.route) }
            Self.record("ElasticElasticsearchContracts2.Query.Async.Stop.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Query.Async.Stop.route) }
            Self.record("ElasticElasticsearchContracts2.Query.DataSource.GetName.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Query.DataSource.GetName.route) }
            Self.record("ElasticElasticsearchContracts2.Query.DataSource.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Query.DataSource.Replace.route) }
            Self.record("ElasticElasticsearchContracts2.Query.DataSource.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Query.DataSource.Delete.route) }
            Self.record("ElasticElasticsearchContracts2.Query.DataSource.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Query.DataSource.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts2.Query.Dataset.GetName.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Query.Dataset.GetName.route) }
            Self.record("ElasticElasticsearchContracts2.Query.Dataset.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Query.Dataset.Replace.route) }
            Self.record("ElasticElasticsearchContracts2.Query.Dataset.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Query.Dataset.Delete.route) }
            Self.record("ElasticElasticsearchContracts2.Query.Dataset.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Query.Dataset.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts2.Query.View.GetName.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Query.View.GetName.route) }
            Self.record("ElasticElasticsearchContracts2.Query.View.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Query.View.Replace.route) }
            Self.record("ElasticElasticsearchContracts2.Query.View.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Query.View.Delete.route) }
            Self.record("ElasticElasticsearchContracts2.Query.View.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Query.View.Get.route) }
            Self.record("ElasticElasticsearchContracts2.Query.Queries.GetId.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Query.Queries.GetId.route) }
            Self.record("ElasticElasticsearchContracts2.Query.Queries.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Query.Queries.Get.route) }
            Self.record("ElasticElasticsearchContracts2.Query.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Query.Run.route) }
            Self.record("ElasticElasticsearchContracts2.Source.Get.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Source.Get.route) }
            Self.record("ElasticElasticsearchContracts2.Source.Head.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Source.Head.route) }
            Self.record("ElasticElasticsearchContracts2.Explain.Get.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Explain.Get.route) }
            Self.record("ElasticElasticsearchContracts2.Explain.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Explain.Run.route) }
            Self.record("ElasticElasticsearchContracts2.Features.Reset.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Features.Reset.Run.route) }
            Self.record("ElasticElasticsearchContracts2.Features.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Features.Get.route) }
            Self.record("ElasticElasticsearchContracts2.FieldCaps.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.FieldCaps.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts2.FieldCaps.Query.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.FieldCaps.Query.route) }
            Self.record("ElasticElasticsearchContracts2.FieldCaps.GetIndex.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.FieldCaps.GetIndex.route) }
            Self.record("ElasticElasticsearchContracts2.FieldCaps.Index.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.FieldCaps.Index.route) }
            Self.record("ElasticElasticsearchContracts2.Fleet.GlobalCheckpoints.Get.route", expected: 4) { Benchmark.consume(ElasticElasticsearchContracts2.Fleet.GlobalCheckpoints.Get.route) }
            Self.record("ElasticElasticsearchContracts2.Fleet.FleetMsearch.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Fleet.FleetMsearch.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts2.Fleet.FleetMsearch.Query.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Fleet.FleetMsearch.Query.route) }
            Self.record("ElasticElasticsearchContracts2.Fleet.FleetMsearch.GetIndex.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Fleet.FleetMsearch.GetIndex.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("ElasticElasticsearchContracts2.Fleet.FleetMsearch.Index.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Fleet.FleetMsearch.Index.route) }
            Self.record("ElasticElasticsearchContracts2.Fleet.FleetSearch.Get.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Fleet.FleetSearch.Get.route) }
            Self.record("ElasticElasticsearchContracts2.Fleet.FleetSearch.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Fleet.FleetSearch.Run.route) }
            Self.record("ElasticElasticsearchContracts2.ScriptContext.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.ScriptContext.Get.route) }
            Self.record("ElasticElasticsearchContracts2.ScriptLanguage.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.ScriptLanguage.Get.route) }
            Self.record("ElasticElasticsearchContracts2.Graph.Explore.Get.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Graph.Explore.Get.route) }
            Self.record("ElasticElasticsearchContracts2.Graph.Explore.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Graph.Explore.Run.route) }
            Self.record("ElasticElasticsearchContracts2.HealthReport.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.HealthReport.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts2.HealthReport.GetFeature.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.HealthReport.GetFeature.route) }
            Self.record("ElasticElasticsearchContracts2.Ilm.Policy.GetPolicy.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Ilm.Policy.GetPolicy.route) }
            Self.record("ElasticElasticsearchContracts2.Ilm.Policy.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Ilm.Policy.Replace.route) }
            Self.record("ElasticElasticsearchContracts2.Ilm.Policy.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Ilm.Policy.Delete.route) }
            Self.record("ElasticElasticsearchContracts2.Ilm.Policy.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Ilm.Policy.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts2.Ilm.Explain.Get.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Ilm.Explain.Get.route) }
            Self.record("ElasticElasticsearchContracts2.Ilm.Status.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Ilm.Status.Get.route) }
            Self.record("ElasticElasticsearchContracts2.Ilm.MigrateToDataTiers.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Ilm.MigrateToDataTiers.Run.route) }
            Self.record("ElasticElasticsearchContracts2.Ilm.Move.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Ilm.Move.Run.route) }
            Self.record("ElasticElasticsearchContracts2.Ilm.Remove.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Ilm.Remove.Run.route) }
            Self.record("ElasticElasticsearchContracts2.Ilm.Retry.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts2.Ilm.Retry.Run.route) }
            Self.record("ElasticElasticsearchContracts2.Ilm.Start.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Ilm.Start.Run.route) }
            Self.record("ElasticElasticsearchContracts2.Ilm.Stop.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts2.Ilm.Stop.Run.route) }
        }
    }
#endif
