# elastic-elasticsearch

An unofficial interface for the Elastic API. Not affiliated with or endorsed by Elastic.

Swift interface to the Elasticsearch API of Elastic, generated from its OpenAPI description.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/elastic-elasticsearch", branch: "main")`
- `.product(name: "Elastic Elasticsearch", package: "elastic-elasticsearch")`
- `.product(name: "Elastic Elasticsearch HTTP Client", package: "elastic-elasticsearch")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Elastic Elasticsearch Test Support", package: "elastic-elasticsearch")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Elastic Elasticsearch` (library)
- `Elastic Elasticsearch HTTP Client` (library)
- `Elastic Elasticsearch Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Elastic_Elasticsearch

- `Elastic.Elasticsearch.Key` (struct)
- `Elastic.Elasticsearch.Path.Ai21Inference` (struct)
- `Elastic.Elasticsearch.Path.AlibabacloudInference` (struct)
- `Elastic.Elasticsearch.Path.AmazonbedrockInference` (struct)
- `Elastic.Elasticsearch.Path.AmazonsagemakerInference` (struct)
- `Elastic.Elasticsearch.Path.AnthropicInference` (struct)
- `Elastic.Elasticsearch.Path.Application` (struct)
- `Elastic.Elasticsearch.Path.Application.Analytics` (struct)
- `Elastic.Elasticsearch.Path.Application.Analytics.Item` (struct)
- `Elastic.Elasticsearch.Path.Application.Collection` (struct)
- `Elastic.Elasticsearch.Path.Application.Collection.Event` (struct)
- `Elastic.Elasticsearch.Path.Application.Collection.EventType` (struct)
- `Elastic.Elasticsearch.Path.Application.SearchApplication` (struct)
- `Elastic.Elasticsearch.Path.Application.SearchApplication.Item` (struct)
- `Elastic.Elasticsearch.Path.Application.SearchApplication.Item.Search` (struct)
- `Elastic.Elasticsearch.Path.AzureaistudioInference` (struct)
- `Elastic.Elasticsearch.Path.AzureopenaiInference` (struct)
- `Elastic.Elasticsearch.Path.CohereInference` (struct)
- `Elastic.Elasticsearch.Path.ConnectorStep` (struct)
- `Elastic.Elasticsearch.Path.ConnectorStep.ApiKeyId` (struct)
- `Elastic.Elasticsearch.Path.ConnectorStep.CheckIn` (struct)
- `Elastic.Elasticsearch.Path.ConnectorStep.Configuration` (struct)
- `Elastic.Elasticsearch.Path.ConnectorStep.Error` (struct)
- `Elastic.Elasticsearch.Path.ConnectorStep.Features` (struct)
- `Elastic.Elasticsearch.Path.ConnectorStep.Filtering` (struct)
- `Elastic.Elasticsearch.Path.ConnectorStep.Filtering.Activate` (struct)
- `Elastic.Elasticsearch.Path.ConnectorStep.Filtering.Validation` (struct)
- `Elastic.Elasticsearch.Path.ConnectorStep.IndexName` (struct)
- `Elastic.Elasticsearch.Path.ConnectorStep.Name` (struct)
- `Elastic.Elasticsearch.Path.ConnectorStep.Native` (struct)
- `Elastic.Elasticsearch.Path.ConnectorStep.Pipeline` (struct)
- `Elastic.Elasticsearch.Path.ConnectorStep.Scheduling` (struct)
- `Elastic.Elasticsearch.Path.ConnectorStep.ServiceType` (struct)
- `Elastic.Elasticsearch.Path.ConnectorStep.Status` (struct)
- `Elastic.Elasticsearch.Path.Context` (struct)
- `Elastic.Elasticsearch.Path.ContextualaiInference` (struct)
- `Elastic.Elasticsearch.Path.CustomInference` (struct)
- `Elastic.Elasticsearch.Path.DeepseekInference` (struct)
- `Elastic.Elasticsearch.Path.Dest` (struct)
- `Elastic.Elasticsearch.Path.ElasticsearchInference` (struct)
- `Elastic.Elasticsearch.Path.ElserInference` (struct)
- `Elastic.Elasticsearch.Path.Feature` (struct)
- `Elastic.Elasticsearch.Path.FireworksaiInference` (struct)
- `Elastic.Elasticsearch.Path.GoogleaistudioInference` (struct)
- `Elastic.Elasticsearch.Path.GooglevertexaiInference` (struct)
- `Elastic.Elasticsearch.Path.GroqInference` (struct)
- `Elastic.Elasticsearch.Path.HuggingfaceInference` (struct)
- `Elastic.Elasticsearch.Path.IndexUuid` (struct)
- `Elastic.Elasticsearch.Path.Item` (struct)
- `Elastic.Elasticsearch.Path.Item.Alias` (struct)
- `Elastic.Elasticsearch.Path.Item.Alias.Item` (struct)
- `Elastic.Elasticsearch.Path.Item.Aliases` (struct)
- `Elastic.Elasticsearch.Path.Item.Aliases.Item` (struct)
- `Elastic.Elasticsearch.Path.Item.Analyze` (struct)
- `Elastic.Elasticsearch.Path.Item.Block` (struct)
- `Elastic.Elasticsearch.Path.Item.BlockStep` (struct)
- `Elastic.Elasticsearch.Path.Item.Bulk` (struct)
- `Elastic.Elasticsearch.Path.Item.Cache` (struct)
- `Elastic.Elasticsearch.Path.Item.Cache.Clear` (struct)
- `Elastic.Elasticsearch.Path.Item.Ccr` (struct)
- `Elastic.Elasticsearch.Path.Item.Ccr.Follow` (struct)
- `Elastic.Elasticsearch.Path.Item.Ccr.ForgetFollower` (struct)
- `Elastic.Elasticsearch.Path.Item.Ccr.Info` (struct)
- `Elastic.Elasticsearch.Path.Item.Ccr.PauseFollow` (struct)
- `Elastic.Elasticsearch.Path.Item.Ccr.ResumeFollow` (struct)
- `Elastic.Elasticsearch.Path.Item.Ccr.Stats` (struct)
- `Elastic.Elasticsearch.Path.Item.Ccr.Unfollow` (struct)
- `Elastic.Elasticsearch.Path.Item.Clone` (struct)
- `Elastic.Elasticsearch.Path.Item.Clone.Item` (struct)
- `Elastic.Elasticsearch.Path.Item.Count` (struct)
- `Elastic.Elasticsearch.Path.Item.Create` (struct)
- `Elastic.Elasticsearch.Path.Item.Create.Item` (struct)
- `Elastic.Elasticsearch.Path.Item.Doc` (struct)
- `Elastic.Elasticsearch.Path.Item.Doc.Item` (struct)
- `Elastic.Elasticsearch.Path.Item.Downsample` (struct)
- `Elastic.Elasticsearch.Path.Item.Eql` (struct)
- `Elastic.Elasticsearch.Path.Item.Eql.Search` (struct)
- `Elastic.Elasticsearch.Path.Item.Explain` (struct)
- `Elastic.Elasticsearch.Path.Item.Explain.Item` (struct)
- `Elastic.Elasticsearch.Path.Item.FieldCaps` (struct)
- `Elastic.Elasticsearch.Path.Item.FieldUsageStats` (struct)
- `Elastic.Elasticsearch.Path.Item.Fleet` (struct)
- `Elastic.Elasticsearch.Path.Item.Fleet.FleetMsearch` (struct)
- `Elastic.Elasticsearch.Path.Item.Fleet.FleetSearch` (struct)
- `Elastic.Elasticsearch.Path.Item.Fleet.GlobalCheckpoints` (struct)
- `Elastic.Elasticsearch.Path.Item.Flush` (struct)
- `Elastic.Elasticsearch.Path.Item.Graph` (struct)
- `Elastic.Elasticsearch.Path.Item.Graph.Explore` (struct)
- `Elastic.Elasticsearch.Path.Item.Ilm` (struct)
- `Elastic.Elasticsearch.Path.Item.Ilm.Explain` (struct)
- `Elastic.Elasticsearch.Path.Item.Ilm.Remove` (struct)
- `Elastic.Elasticsearch.Path.Item.Ilm.Retry` (struct)
- `Elastic.Elasticsearch.Path.Item.KnnEval` (struct)
- `Elastic.Elasticsearch.Path.Item.Lifecycle` (struct)
- `Elastic.Elasticsearch.Path.Item.Lifecycle.Explain` (struct)
- `Elastic.Elasticsearch.Path.Item.Mapping` (struct)
- `Elastic.Elasticsearch.Path.Item.Mapping.Field` (struct)
- `Elastic.Elasticsearch.Path.Item.Mapping.Fields` (struct)
- `Elastic.Elasticsearch.Path.Item.Metric` (struct)
- `Elastic.Elasticsearch.Path.Item.Mget` (struct)
- `Elastic.Elasticsearch.Path.Item.Migration` (struct)
- `Elastic.Elasticsearch.Path.Item.Migration.Deprecations` (struct)
- `Elastic.Elasticsearch.Path.Item.Msearch` (struct)
- `Elastic.Elasticsearch.Path.Item.Msearch.Template` (struct)
- `Elastic.Elasticsearch.Path.Item.Mtermvectors` (struct)
- `Elastic.Elasticsearch.Path.Item.Mvt` (struct)
- `Elastic.Elasticsearch.Path.Item.RankEval` (struct)
- `Elastic.Elasticsearch.Path.Item.Recovery` (struct)
- `Elastic.Elasticsearch.Path.Item.Refresh` (struct)
- `Elastic.Elasticsearch.Path.Item.ReloadSearchAnalyzers` (struct)
- `Elastic.Elasticsearch.Path.Item.Rollup` (struct)
- `Elastic.Elasticsearch.Path.Item.Rollup.Data` (struct)
- `Elastic.Elasticsearch.Path.Item.RollupSearch` (struct)
- `Elastic.Elasticsearch.Path.Item.Search` (struct)
- `Elastic.Elasticsearch.Path.Item.Search.Template` (struct)
- `Elastic.Elasticsearch.Path.Item.SearchShards` (struct)
- `Elastic.Elasticsearch.Path.Item.SearchableSnapshots` (struct)
- `Elastic.Elasticsearch.Path.Item.SearchableSnapshots.Cache` (struct)
- `Elastic.Elasticsearch.Path.Item.SearchableSnapshots.Cache.Clear` (struct)
- `Elastic.Elasticsearch.Path.Item.SearchableSnapshots.Stats` (struct)
- `Elastic.Elasticsearch.Path.Item.Segments` (struct)
- `Elastic.Elasticsearch.Path.Item.Settings` (struct)
- `Elastic.Elasticsearch.Path.Item.Settings.Item` (struct)
- `Elastic.Elasticsearch.Path.Item.ShardStores` (struct)
- `Elastic.Elasticsearch.Path.Item.Shrink` (struct)
- `Elastic.Elasticsearch.Path.Item.Shrink.Item` (struct)
- `Elastic.Elasticsearch.Path.Item.Source` (struct)
- `Elastic.Elasticsearch.Path.Item.Source.Item` (struct)
- `Elastic.Elasticsearch.Path.Item.Split` (struct)
- `Elastic.Elasticsearch.Path.Item.Split.Item` (struct)
- `Elastic.Elasticsearch.Path.Item.Stats` (struct)
- `Elastic.Elasticsearch.Path.Item.TargetIndex` (struct)
- `Elastic.Elasticsearch.Path.Item.TermsEnum` (struct)
- `Elastic.Elasticsearch.Path.Item.Termvectors` (struct)
- `Elastic.Elasticsearch.Path.Item.Termvectors.Item` (struct)
- `Elastic.Elasticsearch.Path.Item.Update` (struct)
- `Elastic.Elasticsearch.Path.Item.Update.Item` (struct)
- `Elastic.Elasticsearch.Path.Item.Validate` (struct)
- `Elastic.Elasticsearch.Path.Item.Validate.Query` (struct)
- `Elastic.Elasticsearch.Path.Item.Y` (struct)
- `Elastic.Elasticsearch.Path.ItemStep` (struct)
- `Elastic.Elasticsearch.Path.ItemStep.NewIndex` (struct)
- `Elastic.Elasticsearch.Path.ItemStep.Rollover` (struct)
- `Elastic.Elasticsearch.Path.JinaaiInference` (struct)
- `Elastic.Elasticsearch.Path.LlamaInference` (struct)
- `Elastic.Elasticsearch.Path.MistralInference` (struct)
- `Elastic.Elasticsearch.Path.NvidiaInference` (struct)
- `Elastic.Elasticsearch.Path.OpenaiInference` (struct)
- `Elastic.Elasticsearch.Path.OpenshiftaiInference` (struct)
- `Elastic.Elasticsearch.Path.Prometheus.Api.V1.Query` (struct)
- `Elastic.Elasticsearch.Path.Prometheus.Api.V1.QueryExemplars` (struct)
- `Elastic.Elasticsearch.Path.Prometheus.Api.V1.QueryRange` (struct)
- `Elastic.Elasticsearch.Path.Prometheus.Api.V1.Series` (struct)
- `Elastic.Elasticsearch.Path.Prometheus.Api.V1.Status` (struct)
- `Elastic.Elasticsearch.Path.Prometheus.Api.V1.Status.Buildinfo` (struct)
- `Elastic.Elasticsearch.Path.Prometheus.Api.V1.Write` (struct)
- `Elastic.Elasticsearch.Path.Prometheus.Dataset` (struct)
- `Elastic.Elasticsearch.Path.Prometheus.Dataset.Api` (struct)
- `Elastic.Elasticsearch.Path.Prometheus.Dataset.Api.V1` (struct)
- `Elastic.Elasticsearch.Path.Prometheus.Dataset.Api.V1.Write` (struct)
- `Elastic.Elasticsearch.Path.Prometheus.Item` (struct)
- `Elastic.Elasticsearch.Path.Prometheus.Item.Api` (struct)
- `Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1` (struct)
- `Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.Label` (struct)
- `Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.Label.Item` (struct)
- `Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.Label.Item.Values` (struct)
- `Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.Labels` (struct)
- `Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.Metadata` (struct)
- `Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.Query` (struct)
- `Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.QueryExemplars` (struct)
- `Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.QueryRange` (struct)
- `Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.Series` (struct)
- `Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.Status` (struct)
- `Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.Status.Buildinfo` (struct)
- `Elastic.Elasticsearch.Path.Prometheus.Metrics` (struct)
- `Elastic.Elasticsearch.Path.Prometheus.Namespace` (struct)
- `Elastic.Elasticsearch.Path.Prometheus.Namespace.Api` (struct)
- `Elastic.Elasticsearch.Path.Prometheus.Namespace.Api.V1` (struct)
- `Elastic.Elasticsearch.Path.Prometheus.Namespace.Api.V1.Write` (struct)
- `Elastic.Elasticsearch.Path.QueryRules` (struct)
- `Elastic.Elasticsearch.Path.RankEval` (struct)
- `Elastic.Elasticsearch.Path.Render` (struct)
- `Elastic.Elasticsearch.Path.Render.Template` (struct)
- `Elastic.Elasticsearch.Path.Render.Template.Item` (struct)
- `Elastic.Elasticsearch.Path.Repository` (struct)
- `Elastic.Elasticsearch.Path.Repository.Status` (struct)
- `Elastic.Elasticsearch.Path.Rollup` (struct)
- `Elastic.Elasticsearch.Path.Rollup.Data` (struct)
- `Elastic.Elasticsearch.Path.Rollup.Data.Item` (struct)
- `Elastic.Elasticsearch.Path.Rollup.Job` (struct)
- `Elastic.Elasticsearch.Path.Rollup.Job.Item` (struct)
- `Elastic.Elasticsearch.Path.Rule` (struct)
- `Elastic.Elasticsearch.Path.Ruleset` (struct)
- `Elastic.Elasticsearch.Path.Ruleset.Rule` (struct)
- `Elastic.Elasticsearch.Path.Ruleset.RuleStep` (struct)
- `Elastic.Elasticsearch.Path.SearchShards` (struct)
- `Elastic.Elasticsearch.Path.SearchableSnapshots` (struct)
- `Elastic.Elasticsearch.Path.SearchableSnapshots.Cache` (struct)
- `Elastic.Elasticsearch.Path.SearchableSnapshots.Cache.Clear` (struct)
- `Elastic.Elasticsearch.Path.SearchableSnapshots.Cache.Stats` (struct)
- `Elastic.Elasticsearch.Path.SearchableSnapshots.Item` (struct)
- `Elastic.Elasticsearch.Path.SearchableSnapshots.Item.Cache` (struct)
- `Elastic.Elasticsearch.Path.SearchableSnapshots.Item.Cache.Stats` (struct)
- `Elastic.Elasticsearch.Path.SearchableSnapshots.Stats` (struct)
- `Elastic.Elasticsearch.Path.Security` (struct)
- `Elastic.Elasticsearch.Path.Security.ApiKey` (struct)
- `Elastic.Elasticsearch.Path.Security.ApiKey.BulkUpdate` (struct)
- `Elastic.Elasticsearch.Path.Security.ApiKey.Clone` (struct)
- `Elastic.Elasticsearch.Path.Security.ApiKey.Grant` (struct)
- `Elastic.Elasticsearch.Path.Security.ApiKey.Item` (struct)
- `Elastic.Elasticsearch.Path.Security.Application` (struct)
- `Elastic.Elasticsearch.Path.Security.Authenticate` (struct)
- `Elastic.Elasticsearch.Path.Security.CrossCluster` (struct)
- `Elastic.Elasticsearch.Path.Security.CrossCluster.ApiKey` (struct)
- `Elastic.Elasticsearch.Path.Security.CrossCluster.ApiKey.Item` (struct)
- `Elastic.Elasticsearch.Path.Security.DelegatePki` (struct)
- `Elastic.Elasticsearch.Path.Security.Enroll` (struct)
- `Elastic.Elasticsearch.Path.Security.Enroll.Kibana` (struct)
- `Elastic.Elasticsearch.Path.Security.Enroll.Node` (struct)
- `Elastic.Elasticsearch.Path.Security.Ids` (struct)
- `Elastic.Elasticsearch.Path.Security.Namespace` (struct)
- `Elastic.Elasticsearch.Path.Security.Oauth2` (struct)
- `Elastic.Elasticsearch.Path.Security.Oauth2.Token` (struct)
- `Elastic.Elasticsearch.Path.Security.Oidc` (struct)
- `Elastic.Elasticsearch.Path.Security.Oidc.Authenticate` (struct)
- `Elastic.Elasticsearch.Path.Security.Oidc.Logout` (struct)
- `Elastic.Elasticsearch.Path.Security.Oidc.Prepare` (struct)
- `Elastic.Elasticsearch.Path.Security.Privilege` (struct)
- `Elastic.Elasticsearch.Path.Security.Privilege.Builtin` (struct)
- `Elastic.Elasticsearch.Path.Security.Privilege.Item` (struct)
- `Elastic.Elasticsearch.Path.Security.Profile` (struct)
- `Elastic.Elasticsearch.Path.Security.Profile.Activate` (struct)
- `Elastic.Elasticsearch.Path.Security.Profile.HasPrivileges` (struct)
- `Elastic.Elasticsearch.Path.Security.Profile.Suggest` (struct)
- `Elastic.Elasticsearch.Path.Security.Query` (struct)
- `Elastic.Elasticsearch.Path.Security.Query.ApiKey` (struct)
- `Elastic.Elasticsearch.Path.Security.Query.Role` (struct)
- `Elastic.Elasticsearch.Path.Security.Query.User` (struct)
- `Elastic.Elasticsearch.Path.Security.Realm` (struct)
- `Elastic.Elasticsearch.Path.Security.Realms` (struct)
- `Elastic.Elasticsearch.Path.Security.Role` (struct)
- `Elastic.Elasticsearch.Path.Security.Role.Item` (struct)
- `Elastic.Elasticsearch.Path.Security.RoleMapping` (struct)
- `Elastic.Elasticsearch.Path.Security.RoleMapping.Item` (struct)
- `Elastic.Elasticsearch.Path.Security.Saml` (struct)
- `Elastic.Elasticsearch.Path.Security.Saml.Authenticate` (struct)
- `Elastic.Elasticsearch.Path.Security.Saml.CompleteLogout` (struct)
- `Elastic.Elasticsearch.Path.Security.Saml.Invalidate` (struct)
- `Elastic.Elasticsearch.Path.Security.Saml.Logout` (struct)
- `Elastic.Elasticsearch.Path.Security.Saml.Metadata` (struct)
- `Elastic.Elasticsearch.Path.Security.Saml.Prepare` (struct)
- `Elastic.Elasticsearch.Path.Security.Saml.Realm` (struct)
- `Elastic.Elasticsearch.Path.Security.Service` (struct)
- `Elastic.Elasticsearch.Path.Security.ServiceStep` (struct)
- `Elastic.Elasticsearch.Path.Security.ServiceStep.Credential` (struct)
- `Elastic.Elasticsearch.Path.Security.ServiceStep.Credential.Token` (struct)
- `Elastic.Elasticsearch.Path.Security.ServiceStep.Credential.Token.Item` (struct)
- `Elastic.Elasticsearch.Path.Security.Settings` (struct)
- `Elastic.Elasticsearch.Path.Security.Stats` (struct)
- `Elastic.Elasticsearch.Path.Security.Uid` (struct)
- `Elastic.Elasticsearch.Path.Security.Uid.Data` (struct)
- `Elastic.Elasticsearch.Path.Security.Uid.Disable` (struct)
- `Elastic.Elasticsearch.Path.Security.Uid.Enable` (struct)
- `Elastic.Elasticsearch.Path.Security.User` (struct)
- `Elastic.Elasticsearch.Path.Security.User.HasPrivileges` (struct)
- `Elastic.Elasticsearch.Path.Security.User.Item` (struct)
- `Elastic.Elasticsearch.Path.Security.User.Item.Disable` (struct)
- `Elastic.Elasticsearch.Path.Security.User.Item.Enable` (struct)
- `Elastic.Elasticsearch.Path.Security.User.Item.Password` (struct)
- `Elastic.Elasticsearch.Path.Security.User.Password` (struct)
- `Elastic.Elasticsearch.Path.Security.User.Privileges` (struct)
- `Elastic.Elasticsearch.Path.Security.UserStep` (struct)
- `Elastic.Elasticsearch.Path.Security.UserStep.HasPrivileges` (struct)
- `Elastic.Elasticsearch.Path.Slm` (struct)
- `Elastic.Elasticsearch.Path.Slm.ExecuteRetention` (struct)
- `Elastic.Elasticsearch.Path.Slm.Policy` (struct)
- `Elastic.Elasticsearch.Path.Slm.PolicyStep` (struct)
- `Elastic.Elasticsearch.Path.Slm.PolicyStep.Execute` (struct)
- `Elastic.Elasticsearch.Path.Slm.Start` (struct)
- `Elastic.Elasticsearch.Path.Slm.Stats` (struct)
- `Elastic.Elasticsearch.Path.Slm.Status` (struct)
- `Elastic.Elasticsearch.Path.Slm.Stop` (struct)
- `Elastic.Elasticsearch.Path.Snapshot` (struct)
- `Elastic.Elasticsearch.Path.Snapshot.Status` (struct)
- `Elastic.Elasticsearch.Path.SnapshotStep` (struct)
- `Elastic.Elasticsearch.Path.SnapshotStep.Clone` (struct)
- `Elastic.Elasticsearch.Path.SnapshotStep.Status` (struct)
- `Elastic.Elasticsearch.Path.SnapshotStep.TargetSnapshot` (struct)
- `Elastic.Elasticsearch.Path.Sql` (struct)
- `Elastic.Elasticsearch.Path.Sql.Async` (struct)
- `Elastic.Elasticsearch.Path.Sql.Async.Delete` (struct)
- `Elastic.Elasticsearch.Path.Sql.Async.Delete.Item` (struct)
- `Elastic.Elasticsearch.Path.Sql.Async.Item` (struct)
- `Elastic.Elasticsearch.Path.Sql.Async.Status` (struct)
- `Elastic.Elasticsearch.Path.Sql.Async.Status.Item` (struct)
- `Elastic.Elasticsearch.Path.Sql.Close` (struct)
- `Elastic.Elasticsearch.Path.Sql.Translate` (struct)
- `Elastic.Elasticsearch.Path.Ssl` (struct)
- `Elastic.Elasticsearch.Path.Ssl.Certificates` (struct)
- `Elastic.Elasticsearch.Path.Streams` (struct)
- `Elastic.Elasticsearch.Path.Streams.Item` (struct)
- `Elastic.Elasticsearch.Path.Streams.Status` (struct)
- `Elastic.Elasticsearch.Path.Synonyms` (struct)
- `Elastic.Elasticsearch.Path.Synonyms.Item` (struct)
- `Elastic.Elasticsearch.Path.Target` (struct)
- `Elastic.Elasticsearch.Path.TaskType` (struct)
- `Elastic.Elasticsearch.Path.TaskType.All` (struct)
- `Elastic.Elasticsearch.Path.Tasks` (struct)
- `Elastic.Elasticsearch.Path.Tasks.Cancel` (struct)
- `Elastic.Elasticsearch.Path.Tasks.Item` (struct)
- `Elastic.Elasticsearch.Path.TextStructure` (struct)
- `Elastic.Elasticsearch.Path.TextStructure.FindFieldStructure` (struct)
- `Elastic.Elasticsearch.Path.TextStructure.FindMessageStructure` (struct)
- `Elastic.Elasticsearch.Path.TextStructure.FindStructure` (struct)
- `Elastic.Elasticsearch.Path.TextStructure.TestGrokPattern` (struct)
- `Elastic.Elasticsearch.Path.Transform` (struct)
- `Elastic.Elasticsearch.Path.Transform.NodeStats` (struct)
- `Elastic.Elasticsearch.Path.Transform.Preview` (struct)
- `Elastic.Elasticsearch.Path.Transform.SetUpgradeMode` (struct)
- `Elastic.Elasticsearch.Path.Transform.Upgrade` (struct)
- `Elastic.Elasticsearch.Path.TransformStep` (struct)
- `Elastic.Elasticsearch.Path.TransformStep.Preview` (struct)
- `Elastic.Elasticsearch.Path.TransformStep.Stats` (struct)
- `Elastic.Elasticsearch.Path.UpdateByQuery` (struct)
- `Elastic.Elasticsearch.Path.UpdateByQuery.Item` (struct)
- `Elastic.Elasticsearch.Path.VoyageaiInference` (struct)
- `Elastic.Elasticsearch.Path.Watcher` (struct)
- `Elastic.Elasticsearch.Path.Watcher.Metric` (struct)
- `Elastic.Elasticsearch.Path.Watcher.Query` (struct)
- `Elastic.Elasticsearch.Path.Watcher.Query.Watches` (struct)
- `Elastic.Elasticsearch.Path.Watcher.Settings` (struct)
- `Elastic.Elasticsearch.Path.Watcher.Start` (struct)
- `Elastic.Elasticsearch.Path.Watcher.Stats` (struct)
- `Elastic.Elasticsearch.Path.Watcher.Stop` (struct)
- `Elastic.Elasticsearch.Path.Watcher.Watch` (struct)
- `Elastic.Elasticsearch.Path.Watcher.Watch.Execute` (struct)
- `Elastic.Elasticsearch.Path.Watcher.Watch.Item` (struct)
- `Elastic.Elasticsearch.Path.Watcher.Watch.Item.Execute` (struct)
- `Elastic.Elasticsearch.Path.Watcher.WatchStep` (struct)
- `Elastic.Elasticsearch.Path.Watcher.WatchStep.Ack` (struct)
- `Elastic.Elasticsearch.Path.Watcher.WatchStep.Action` (struct)
- `Elastic.Elasticsearch.Path.Watcher.WatchStep.Activate` (struct)
- `Elastic.Elasticsearch.Path.Watcher.WatchStep.Deactivate` (struct)
- `Elastic.Elasticsearch.Path.WatsonxInference` (struct)
- `Elastic.Elasticsearch.Path.Xpack` (struct)
- `Elastic.Elasticsearch.Path.Xpack.Usage` (struct)

### Elastic_Elasticsearch_Calls_1

- `481` (generated declarations)

### Elastic_Elasticsearch_Contracts_1

- `508` (generated declarations)

### Elastic_Elasticsearch_Contracts_2

- `524` (generated declarations)

### Elastic_Elasticsearch_Contracts_3

- `427` (generated declarations)

### Elastic_Elasticsearch_Contracts_4

- `314` (generated declarations)

### Elastic_Elasticsearch_Contracts_5

- `434` (generated declarations)

### Elastic_Elasticsearch_Contracts_6

- `362` (generated declarations)

### Elastic_Elasticsearch_Contracts_7

- `546` (generated declarations)

### Elastic_Elasticsearch_Contracts_8

- `250` (generated declarations)

### Elastic_Elasticsearch_Test_Support

- `ElasticElasticsearchContracts.API.Laws` (enum)

### Elastic_Elasticsearch_Types

- `446` (generated declarations)

### Elastic_Elasticsearch_Types_1

- `746` (generated declarations)

### Elastic_Elasticsearch_Types_2

- `663` (generated declarations)

### Elastic_Elasticsearch_Types_3

- `610` (generated declarations)

### Elastic_Elasticsearch_Types_4

- `537` (generated declarations)

### Elastic_Elasticsearch_Types_5

- `415` (generated declarations)

## Operations

### `ElasticElasticsearchContracts.API`

- `asyncSearchIndex(index:_:_:)`: `POST /{index}/_async_search`
- `deleteByQueryIndex(index:_:_:)`: `POST /{index}/_delete_by_query`
- `close(index:_:)`: `POST /{index}/_close`
- `get(index:_:)`: `GET /{index}`
- `replace(index:_:_:)`: `PUT /{index}`
- `delete(index:_:)`: `DELETE /{index}`
- `head(index:_:)`: `HEAD /{index}`
- `diskUsage(index:_:)`: `POST /{index}/_disk_usage`
- `forcemergeIndex(index:_:)`: `POST /{index}/_forcemerge`
- `open(index:_:)`: `POST /{index}/_open`
- `get()`: `GET /`
- `head()`: `HEAD /`
- `pitIndex(index:_:_:)`: `POST /{index}/_pit`
- `updateByQueryIndex(index:_:_:)`: `POST /{index}/_update_by_query`

### `ElasticElasticsearchContracts1.AsyncSearch`

- `get(id:_:)`: `GET /_async_search/{id}`
- `delete(id:)`: `DELETE /_async_search/{id}`
- `callAsFunction(_:_:)`: `POST /_async_search`

### `ElasticElasticsearchContracts1.AsyncSearch.Status`

- `get(id:_:)`: `GET /_async_search/status/{id}`

### `ElasticElasticsearchContracts1.Bulk`

- `callAsFunction(_:_:)`: `POST /_bulk`
- `put(_:_:)`: `PUT /_bulk`
- `callAsFunction(index:_:_:)`: `POST /{index}/_bulk`
- `put(index:_:_:)`: `PUT /{index}/_bulk`

### `ElasticElasticsearchContracts1.Cat`

- `get()`: `GET /_cat`

### `ElasticElasticsearchContracts1.Cat.Aliases`

- `list(_:)`: `GET /_cat/aliases`
- `list(name:_:)`: `GET /_cat/aliases/{name}`

### `ElasticElasticsearchContracts1.Cat.Allocation`

- `list(_:)`: `GET /_cat/allocation`
- `list(nodeId:_:)`: `GET /_cat/allocation/{nodeId}`

### `ElasticElasticsearchContracts1.Cat.CircuitBreaker`

- `list(_:)`: `GET /_cat/circuit_breaker`
- `list(circuitBreakerPatterns:_:)`: `GET /_cat/circuit_breaker/{circuitBreakerPatterns}`

### `ElasticElasticsearchContracts1.Cat.ComponentTemplates`

- `list(_:)`: `GET /_cat/component_templates`
- `list(name:_:)`: `GET /_cat/component_templates/{name}`

### `ElasticElasticsearchContracts1.Cat.Count`

- `list(_:)`: `GET /_cat/count`
- `callAsFunction(_:_:)`: `POST /_cat/count`
- `list(index:_:)`: `GET /_cat/count/{index}`
- `callAsFunction(index:_:_:)`: `POST /_cat/count/{index}`

### `ElasticElasticsearchContracts1.Cat.Fielddata`

- `list(_:)`: `GET /_cat/fielddata`
- `list(fields:_:)`: `GET /_cat/fielddata/{fields}`

### `ElasticElasticsearchContracts1.Cat.Health`

- `list(_:)`: `GET /_cat/health`

### `ElasticElasticsearchContracts1.Cat.Indices`

- `list(_:)`: `GET /_cat/indices`
- `list(index:_:)`: `GET /_cat/indices/{index}`

### `ElasticElasticsearchContracts1.Cat.Master`

- `list(_:)`: `GET /_cat/master`

### `ElasticElasticsearchContracts1.Cat.Ml.AnomalyDetectors`

- `list(_:)`: `GET /_cat/ml/anomaly_detectors`
- `list(jobId:_:)`: `GET /_cat/ml/anomaly_detectors/{jobId}`

### `ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics`

- `list(_:)`: `GET /_cat/ml/data_frame/analytics`
- `list(id:_:)`: `GET /_cat/ml/data_frame/analytics/{id}`

### `ElasticElasticsearchContracts1.Cat.Ml.Datafeeds`

- `list(_:)`: `GET /_cat/ml/datafeeds`
- `list(datafeedId:_:)`: `GET /_cat/ml/datafeeds/{datafeedId}`

### `ElasticElasticsearchContracts1.Cat.Ml.TrainedModels`

- `list(_:)`: `GET /_cat/ml/trained_models`
- `list(modelId:_:)`: `GET /_cat/ml/trained_models/{modelId}`

### `ElasticElasticsearchContracts1.Cat.Nodeattrs`

- `list(_:)`: `GET /_cat/nodeattrs`

### `ElasticElasticsearchContracts1.Cat.Nodes`

- `list(_:)`: `GET /_cat/nodes`

### `ElasticElasticsearchContracts1.Cat.PendingTasks`

- `list(_:)`: `GET /_cat/pending_tasks`

### `ElasticElasticsearchContracts1.Cat.Plugins`

- `list(_:)`: `GET /_cat/plugins`

### `ElasticElasticsearchContracts1.Cat.Recovery`

- `list(_:)`: `GET /_cat/recovery`
- `list(index:_:)`: `GET /_cat/recovery/{index}`

### `ElasticElasticsearchContracts1.Cat.Repositories`

- `list(_:)`: `GET /_cat/repositories`

### `ElasticElasticsearchContracts1.Cat.Segments`

- `list(_:)`: `GET /_cat/segments`
- `list(index:_:)`: `GET /_cat/segments/{index}`

### `ElasticElasticsearchContracts1.Cat.Shards`

- `list(_:)`: `GET /_cat/shards`
- `list(index:_:)`: `GET /_cat/shards/{index}`

### `ElasticElasticsearchContracts1.Cat.Snapshots`

- `list(_:)`: `GET /_cat/snapshots`
- `list(repository:_:)`: `GET /_cat/snapshots/{repository}`

### `ElasticElasticsearchContracts1.Cat.Tasks`

- `list(_:)`: `GET /_cat/tasks`

### `ElasticElasticsearchContracts1.Cat.Templates`

- `list(_:)`: `GET /_cat/templates`
- `list(name:_:)`: `GET /_cat/templates/{name}`

### `ElasticElasticsearchContracts1.Cat.ThreadPool`

- `list(_:)`: `GET /_cat/thread_pool`
- `list(threadPoolPatterns:_:)`: `GET /_cat/thread_pool/{threadPoolPatterns}`

### `ElasticElasticsearchContracts1.Cat.Transforms`

- `list(_:)`: `GET /_cat/transforms`
- `list(transformId:_:)`: `GET /_cat/transforms/{transformId}`

### `ElasticElasticsearchContracts1.Ccr.AutoFollow`

- `get(name:_:)`: `GET /_ccr/auto_follow/{name}`
- `replace(name:_:_:)`: `PUT /_ccr/auto_follow/{name}`
- `delete(name:_:)`: `DELETE /_ccr/auto_follow/{name}`
- `get(_:)`: `GET /_ccr/auto_follow`
- `pause(name:_:)`: `POST /_ccr/auto_follow/{name}/pause`
- `resume(name:_:)`: `POST /_ccr/auto_follow/{name}/resume`

### `ElasticElasticsearchContracts1.Ccr.Follow`

- `replace(index:_:_:)`: `PUT /{index}/_ccr/follow`

### `ElasticElasticsearchContracts1.Ccr.ForgetFollower`

- `callAsFunction(index:_:_:)`: `POST /{index}/_ccr/forget_follower`

### `ElasticElasticsearchContracts1.Ccr.Info`

- `get(index:_:)`: `GET /{index}/_ccr/info`

### `ElasticElasticsearchContracts1.Ccr.PauseFollow`

- `callAsFunction(index:_:)`: `POST /{index}/_ccr/pause_follow`

### `ElasticElasticsearchContracts1.Ccr.ResumeFollow`

- `callAsFunction(index:_:_:)`: `POST /{index}/_ccr/resume_follow`

### `ElasticElasticsearchContracts1.Ccr.Stats`

- `get(index:_:)`: `GET /{index}/_ccr/stats`
- `get(_:)`: `GET /_ccr/stats`

### `ElasticElasticsearchContracts1.Ccr.Unfollow`

- `callAsFunction(index:_:)`: `POST /{index}/_ccr/unfollow`

### `ElasticElasticsearchContracts1.Cluster.Allocation.Explain`

- `get(_:_:)`: `GET /_cluster/allocation/explain`
- `callAsFunction(_:_:)`: `POST /_cluster/allocation/explain`

### `ElasticElasticsearchContracts1.Cluster.Health`

- `get(_:)`: `GET /_cluster/health`
- `get(index:_:)`: `GET /_cluster/health/{index}`

### `ElasticElasticsearchContracts1.Cluster.PendingTasks`

- `get(_:)`: `GET /_cluster/pending_tasks`

### `ElasticElasticsearchContracts1.Cluster.Reroute`

- `callAsFunction(_:_:)`: `POST /_cluster/reroute`

### `ElasticElasticsearchContracts1.Cluster.Settings`

- `get(_:)`: `GET /_cluster/settings`
- `replace(_:_:)`: `PUT /_cluster/settings`

### `ElasticElasticsearchContracts1.Cluster.State`

- `get(_:)`: `GET /_cluster/state`
- `get(metric:_:)`: `GET /_cluster/state/{metric}`
- `get(metric:index:_:)`: `GET /_cluster/state/{metric}/{index}`

### `ElasticElasticsearchContracts1.Cluster.Stats`

- `get(_:)`: `GET /_cluster/stats`

### `ElasticElasticsearchContracts1.Cluster.Stats.Nodes`

- `get(nodeId:_:)`: `GET /_cluster/stats/nodes/{nodeId}`

### `ElasticElasticsearchContracts1.Cluster.VotingConfigExclusions`

- `create(_:)`: `POST /_cluster/voting_config_exclusions`
- `delete(_:)`: `DELETE /_cluster/voting_config_exclusions`

### `ElasticElasticsearchContracts1.ComponentTemplate`

- `get(name:_:)`: `GET /_component_template/{name}`
- `post(name:_:_:)`: `POST /_component_template/{name}`
- `replace(name:_:_:)`: `PUT /_component_template/{name}`
- `delete(name:_:)`: `DELETE /_component_template/{name}`
- `head(name:_:)`: `HEAD /_component_template/{name}`
- `get(_:)`: `GET /_component_template`

### `ElasticElasticsearchContracts1.Info`

- `get(target:)`: `GET /_info/{target}`

### `ElasticElasticsearchContracts1.Pit`

- `delete(_:)`: `DELETE /_pit`

### `ElasticElasticsearchContracts1.Reindex`

- `cancel(taskId:_:)`: `POST /_reindex/{taskId}/_cancel`
- `get(taskId:_:)`: `GET /_reindex/{taskId}`
- `get(_:)`: `GET /_reindex`
- `callAsFunction(_:_:)`: `POST /_reindex`
- `rethrottle(taskId:_:)`: `POST /_reindex/{taskId}/_rethrottle`

### `ElasticElasticsearchContracts1.Search`

- `get(_:_:)`: `GET /_search`
- `callAsFunction(_:_:)`: `POST /_search`
- `get(index:_:_:)`: `GET /{index}/_search`
- `callAsFunction(index:_:_:)`: `POST /{index}/_search`

### `ElasticElasticsearchContracts1.Search.Scroll`

- `get(_:_:)`: `GET /_search/scroll`
- `callAsFunction(_:_:)`: `POST /_search/scroll`
- `delete(_:)`: `DELETE /_search/scroll`
- `get(scrollId:_:_:)`: `GET /_search/scroll/{scrollId}`
- `callAsFunction(scrollId:_:_:)`: `POST /_search/scroll/{scrollId}`
- `delete(scrollId:_:)`: `DELETE /_search/scroll/{scrollId}`

### `ElasticElasticsearchContracts1.Search.Template`

- `get(_:_:)`: `GET /_search/template`
- `callAsFunction(_:_:)`: `POST /_search/template`
- `get(index:_:_:)`: `GET /{index}/_search/template`
- `callAsFunction(index:_:_:)`: `POST /{index}/_search/template`

### `ElasticElasticsearchContracts2.Connector`

- `get(connectorId:_:)`: `GET /_connector/{connectorId}`
- `replace(connectorId:_:)`: `PUT /_connector/{connectorId}`
- `delete(connectorId:_:)`: `DELETE /_connector/{connectorId}`
- `list(_:)`: `GET /_connector`
- `create(_:)`: `POST /_connector`
- `replace(_:)`: `PUT /_connector`

### `ElasticElasticsearchContracts2.Connector.ApiKeyId`

- `replace(connectorId:_:)`: `PUT /_connector/{connectorId}/_api_key_id`

### `ElasticElasticsearchContracts2.Connector.CheckIn`

- `replace(connectorId:)`: `PUT /_connector/{connectorId}/_check_in`

### `ElasticElasticsearchContracts2.Connector.Configuration`

- `replace(connectorId:_:)`: `PUT /_connector/{connectorId}/_configuration`

### `ElasticElasticsearchContracts2.Connector.Error`

- `replace(connectorId:_:)`: `PUT /_connector/{connectorId}/_error`

### `ElasticElasticsearchContracts2.Connector.Features`

- `replace(connectorId:_:)`: `PUT /_connector/{connectorId}/_features`

### `ElasticElasticsearchContracts2.Connector.Filtering`

- `replace(connectorId:_:)`: `PUT /_connector/{connectorId}/_filtering`

### `ElasticElasticsearchContracts2.Connector.Filtering.Activate`

- `callAsFunction(connectorId:)`: `PUT /_connector/{connectorId}/_filtering/_activate`

### `ElasticElasticsearchContracts2.Connector.Filtering.Validation`

- `replace(connectorId:_:)`: `PUT /_connector/{connectorId}/_filtering/_validation`

### `ElasticElasticsearchContracts2.Connector.IndexName`

- `replace(connectorId:_:)`: `PUT /_connector/{connectorId}/_index_name`

### `ElasticElasticsearchContracts2.Connector.Name`

- `replace(connectorId:_:)`: `PUT /_connector/{connectorId}/_name`

### `ElasticElasticsearchContracts2.Connector.Native`

- `replace(connectorId:_:)`: `PUT /_connector/{connectorId}/_native`

### `ElasticElasticsearchContracts2.Connector.Pipeline`

- `replace(connectorId:_:)`: `PUT /_connector/{connectorId}/_pipeline`

### `ElasticElasticsearchContracts2.Connector.Scheduling`

- `replace(connectorId:_:)`: `PUT /_connector/{connectorId}/_scheduling`

### `ElasticElasticsearchContracts2.Connector.ServiceType`

- `replace(connectorId:_:)`: `PUT /_connector/{connectorId}/_service_type`

### `ElasticElasticsearchContracts2.Connector.Status`

- `replace(connectorId:_:)`: `PUT /_connector/{connectorId}/_status`

### `ElasticElasticsearchContracts2.Connector.SyncJob`

- `get(connectorSyncJobId:)`: `GET /_connector/_sync_job/{connectorSyncJobId}`
- `delete(connectorSyncJobId:)`: `DELETE /_connector/_sync_job/{connectorSyncJobId}`
- `list(_:)`: `GET /_connector/_sync_job`
- `create(_:)`: `POST /_connector/_sync_job`

### `ElasticElasticsearchContracts2.Connector.SyncJob.Cancel`

- `callAsFunction(connectorSyncJobId:)`: `PUT /_connector/_sync_job/{connectorSyncJobId}/_cancel`

### `ElasticElasticsearchContracts2.Connector.SyncJob.CheckIn`

- `replace(connectorSyncJobId:)`: `PUT /_connector/_sync_job/{connectorSyncJobId}/_check_in`

### `ElasticElasticsearchContracts2.Connector.SyncJob.Claim`

- `replace(connectorSyncJobId:_:)`: `PUT /_connector/_sync_job/{connectorSyncJobId}/_claim`

### `ElasticElasticsearchContracts2.Connector.SyncJob.Error`

- `replace(connectorSyncJobId:_:)`: `PUT /_connector/_sync_job/{connectorSyncJobId}/_error`

### `ElasticElasticsearchContracts2.Connector.SyncJob.Stats`

- `replace(connectorSyncJobId:_:)`: `PUT /_connector/_sync_job/{connectorSyncJobId}/_stats`

### `ElasticElasticsearchContracts2.Count`

- `get(_:_:)`: `GET /_count`
- `callAsFunction(_:_:)`: `POST /_count`
- `get(index:_:_:)`: `GET /{index}/_count`
- `callAsFunction(index:_:_:)`: `POST /{index}/_count`

### `ElasticElasticsearchContracts2.Create`

- `callAsFunction(index:id:_:_:)`: `POST /{index}/_create/{id}`
- `put(index:id:_:_:)`: `PUT /{index}/_create/{id}`

### `ElasticElasticsearchContracts2.Dangling`

- `update(indexUuid:_:)`: `POST /_dangling/{indexUuid}`
- `delete(indexUuid:_:)`: `DELETE /_dangling/{indexUuid}`
- `get()`: `GET /_dangling`

### `ElasticElasticsearchContracts2.DeleteByQuery`

- `rethrottle(taskId:_:)`: `POST /_delete_by_query/{taskId}/_rethrottle`

### `ElasticElasticsearchContracts2.Doc`

- `get(index:id:_:)`: `GET /{index}/_doc/{id}`
- `post(index:id:_:_:)`: `POST /{index}/_doc/{id}`
- `replace(index:id:_:_:)`: `PUT /{index}/_doc/{id}`
- `delete(index:id:_:)`: `DELETE /{index}/_doc/{id}`
- `head(index:id:_:)`: `HEAD /{index}/_doc/{id}`
- `create(index:_:_:)`: `POST /{index}/_doc`

### `ElasticElasticsearchContracts2.Encryption.Reset`

- `callAsFunction(_:)`: `POST /_encryption/_reset`

### `ElasticElasticsearchContracts2.Enrich.Policy`

- `get(name:_:)`: `GET /_enrich/policy/{name}`
- `replace(name:_:_:)`: `PUT /_enrich/policy/{name}`
- `delete(name:_:)`: `DELETE /_enrich/policy/{name}`
- `get(_:)`: `GET /_enrich/policy`

### `ElasticElasticsearchContracts2.Enrich.Policy.Execute`

- `callAsFunction(name:_:)`: `PUT /_enrich/policy/{name}/_execute`

### `ElasticElasticsearchContracts2.Enrich.Stats`

- `get(_:)`: `GET /_enrich/_stats`

### `ElasticElasticsearchContracts2.Eql.Search`

- `get(id:_:)`: `GET /_eql/search/{id}`
- `delete(id:)`: `DELETE /_eql/search/{id}`
- `get(index:_:_:)`: `GET /{index}/_eql/search`
- `callAsFunction(index:_:_:)`: `POST /{index}/_eql/search`

### `ElasticElasticsearchContracts2.Eql.Search.Status`

- `get(id:)`: `GET /_eql/search/status/{id}`

### `ElasticElasticsearchContracts2.Explain`

- `get(index:id:_:_:)`: `GET /{index}/_explain/{id}`
- `callAsFunction(index:id:_:_:)`: `POST /{index}/_explain/{id}`

### `ElasticElasticsearchContracts2.Features`

- `get(_:)`: `GET /_features`

### `ElasticElasticsearchContracts2.Features.Reset`

- `callAsFunction(_:)`: `POST /_features/_reset`

### `ElasticElasticsearchContracts2.FieldCaps`

- `get(_:_:)`: `GET /_field_caps`
- `callAsFunction(_:_:)`: `POST /_field_caps`
- `get(index:_:_:)`: `GET /{index}/_field_caps`
- `callAsFunction(index:_:_:)`: `POST /{index}/_field_caps`

### `ElasticElasticsearchContracts2.Fleet.FleetMsearch`

- `get(_:_:)`: `GET /_fleet/_fleet_msearch`
- `callAsFunction(_:_:)`: `POST /_fleet/_fleet_msearch`
- `get(index:_:_:)`: `GET /{index}/_fleet/_fleet_msearch`
- `callAsFunction(index:_:_:)`: `POST /{index}/_fleet/_fleet_msearch`

### `ElasticElasticsearchContracts2.Fleet.FleetSearch`

- `get(index:_:_:)`: `GET /{index}/_fleet/_fleet_search`
- `callAsFunction(index:_:_:)`: `POST /{index}/_fleet/_fleet_search`

### `ElasticElasticsearchContracts2.Fleet.GlobalCheckpoints`

- `get(index:_:)`: `GET /{index}/_fleet/global_checkpoints`

### `ElasticElasticsearchContracts2.Graph.Explore`

- `get(index:_:_:)`: `GET /{index}/_graph/explore`
- `callAsFunction(index:_:_:)`: `POST /{index}/_graph/explore`

### `ElasticElasticsearchContracts2.HealthReport`

- `get(_:)`: `GET /_health_report`
- `get(feature:_:)`: `GET /_health_report/{feature}`

### `ElasticElasticsearchContracts2.Ilm.Explain`

- `get(index:_:)`: `GET /{index}/_ilm/explain`

### `ElasticElasticsearchContracts2.Ilm.MigrateToDataTiers`

- `callAsFunction(_:_:)`: `POST /_ilm/migrate_to_data_tiers`

### `ElasticElasticsearchContracts2.Ilm.Move`

- `callAsFunction(index:_:)`: `POST /_ilm/move/{index}`

### `ElasticElasticsearchContracts2.Ilm.Policy`

- `get(policy:_:)`: `GET /_ilm/policy/{policy}`
- `replace(policy:_:_:)`: `PUT /_ilm/policy/{policy}`
- `delete(policy:_:)`: `DELETE /_ilm/policy/{policy}`
- `get(_:)`: `GET /_ilm/policy`

### `ElasticElasticsearchContracts2.Ilm.Remove`

- `callAsFunction(index:)`: `POST /{index}/_ilm/remove`

### `ElasticElasticsearchContracts2.Ilm.Retry`

- `callAsFunction(index:)`: `POST /{index}/_ilm/retry`

### `ElasticElasticsearchContracts2.Ilm.Start`

- `callAsFunction(_:)`: `POST /_ilm/start`

### `ElasticElasticsearchContracts2.Ilm.Status`

- `get()`: `GET /_ilm/status`

### `ElasticElasticsearchContracts2.Ilm.Stop`

- `callAsFunction(_:)`: `POST /_ilm/stop`

### `ElasticElasticsearchContracts2.Query`

- `callAsFunction(_:_:)`: `POST /_query`

### `ElasticElasticsearchContracts2.Query.Async`

- `callAsFunction(_:_:)`: `POST /_query/async`
- `get(id:_:)`: `GET /_query/async/{id}`
- `delete(id:)`: `DELETE /_query/async/{id}`
- `stop(id:_:)`: `POST /_query/async/{id}/stop`

### `ElasticElasticsearchContracts2.Query.DataSource`

- `get(name:_:)`: `GET /_query/data_source/{name}`
- `replace(name:_:_:)`: `PUT /_query/data_source/{name}`
- `delete(name:_:)`: `DELETE /_query/data_source/{name}`
- `get(_:)`: `GET /_query/data_source`

### `ElasticElasticsearchContracts2.Query.Dataset`

- `get(name:_:)`: `GET /_query/dataset/{name}`
- `replace(name:_:_:)`: `PUT /_query/dataset/{name}`
- `delete(name:_:)`: `DELETE /_query/dataset/{name}`
- `get(_:)`: `GET /_query/dataset`

### `ElasticElasticsearchContracts2.Query.Queries`

- `get(id:)`: `GET /_query/queries/{id}`
- `get()`: `GET /_query/queries`

### `ElasticElasticsearchContracts2.Query.View`

- `get(name:)`: `GET /_query/view/{name}`
- `replace(name:_:_:)`: `PUT /_query/view/{name}`
- `delete(name:)`: `DELETE /_query/view/{name}`
- `get()`: `GET /_query/view`

### `ElasticElasticsearchContracts2.Remote.Info`

- `get()`: `GET /_remote/info`

### `ElasticElasticsearchContracts2.ScriptContext`

- `get()`: `GET /_script_context`

### `ElasticElasticsearchContracts2.ScriptLanguage`

- `get()`: `GET /_script_language`

### `ElasticElasticsearchContracts2.Scripts`

- `get(id:_:)`: `GET /_scripts/{id}`
- `post(id:_:_:)`: `POST /_scripts/{id}`
- `replace(id:_:_:)`: `PUT /_scripts/{id}`
- `delete(id:_:)`: `DELETE /_scripts/{id}`
- `post(id:context:_:_:)`: `POST /_scripts/{id}/{context}`
- `replace(id:context:_:_:)`: `PUT /_scripts/{id}/{context}`

### `ElasticElasticsearchContracts2.Scripts.Painless.Execute`

- `get(_:)`: `GET /_scripts/painless/_execute`
- `callAsFunction(_:)`: `POST /_scripts/painless/_execute`

### `ElasticElasticsearchContracts2.Source`

- `get(index:id:_:)`: `GET /{index}/_source/{id}`
- `head(index:id:_:)`: `HEAD /{index}/_source/{id}`

### `ElasticElasticsearchContracts3.Alias`

- `get(index:name:_:)`: `GET /{index}/_alias/{name}`
- `post(index:name:_:_:)`: `POST /{index}/_alias/{name}`
- `replace(index:name:_:_:)`: `PUT /{index}/_alias/{name}`
- `delete(index:name:_:)`: `DELETE /{index}/_alias/{name}`
- `head(index:name:_:)`: `HEAD /{index}/_alias/{name}`
- `get(name:_:)`: `GET /_alias/{name}`
- `head(name:_:)`: `HEAD /_alias/{name}`
- `get(_:)`: `GET /_alias`
- `get(index:_:)`: `GET /{index}/_alias`

### `ElasticElasticsearchContracts3.Aliases`

- `post(index:name:_:_:)`: `POST /{index}/_aliases/{name}`
- `replace(index:name:_:_:)`: `PUT /{index}/_aliases/{name}`
- `delete(index:name:_:)`: `DELETE /{index}/_aliases/{name}`
- `create(_:_:)`: `POST /_aliases`

### `ElasticElasticsearchContracts3.Analyze`

- `get(_:_:)`: `GET /_analyze`
- `callAsFunction(_:_:)`: `POST /_analyze`
- `get(index:_:_:)`: `GET /{index}/_analyze`
- `callAsFunction(index:_:_:)`: `POST /{index}/_analyze`

### `ElasticElasticsearchContracts3.Block`

- `replace(index:block:_:)`: `PUT /{index}/_block/{block}`
- `delete(index:block:_:)`: `DELETE /{index}/_block/{block}`

### `ElasticElasticsearchContracts3.Cache.Clear`

- `callAsFunction(_:)`: `POST /_cache/clear`
- `callAsFunction(index:_:)`: `POST /{index}/_cache/clear`

### `ElasticElasticsearchContracts3.Clone`

- `callAsFunction(index:target:_:_:)`: `POST /{index}/_clone/{target}`
- `put(index:target:_:_:)`: `PUT /{index}/_clone/{target}`

### `ElasticElasticsearchContracts3.CreateFrom`

- `callAsFunction(source:dest:_:)`: `POST /_create_from/{source}/{dest}`
- `put(source:dest:_:)`: `PUT /_create_from/{source}/{dest}`

### `ElasticElasticsearchContracts3.DataStream`

- `get(name:_:)`: `GET /_data_stream/{name}`
- `replace(name:_:)`: `PUT /_data_stream/{name}`
- `delete(name:_:)`: `DELETE /_data_stream/{name}`
- `get(_:)`: `GET /_data_stream`

### `ElasticElasticsearchContracts3.DataStream.Lifecycle`

- `get(name:_:)`: `GET /_data_stream/{name}/_lifecycle`
- `replace(name:_:_:)`: `PUT /_data_stream/{name}/_lifecycle`
- `delete(name:_:)`: `DELETE /_data_stream/{name}/_lifecycle`

### `ElasticElasticsearchContracts3.DataStream.Mappings`

- `get(name:_:)`: `GET /_data_stream/{name}/_mappings`
- `replace(name:_:_:)`: `PUT /_data_stream/{name}/_mappings`

### `ElasticElasticsearchContracts3.DataStream.Migrate`

- `callAsFunction(name:_:)`: `POST /_data_stream/_migrate/{name}`

### `ElasticElasticsearchContracts3.DataStream.Modify`

- `callAsFunction(_:)`: `POST /_data_stream/_modify`

### `ElasticElasticsearchContracts3.DataStream.Options`

- `get(name:_:)`: `GET /_data_stream/{name}/_options`
- `replace(name:_:_:)`: `PUT /_data_stream/{name}/_options`
- `delete(name:_:)`: `DELETE /_data_stream/{name}/_options`

### `ElasticElasticsearchContracts3.DataStream.Promote`

- `callAsFunction(name:_:)`: `POST /_data_stream/_promote/{name}`

### `ElasticElasticsearchContracts3.DataStream.Settings`

- `get(name:_:)`: `GET /_data_stream/{name}/_settings`
- `replace(name:_:_:)`: `PUT /_data_stream/{name}/_settings`

### `ElasticElasticsearchContracts3.DataStream.Stats`

- `get(_:)`: `GET /_data_stream/_stats`
- `get(name:_:)`: `GET /_data_stream/{name}/_stats`

### `ElasticElasticsearchContracts3.Downsample`

- `callAsFunction(index:targetIndex:_:)`: `POST /{index}/_downsample/{targetIndex}`

### `ElasticElasticsearchContracts3.FieldUsageStats`

- `get(index:_:)`: `GET /{index}/_field_usage_stats`

### `ElasticElasticsearchContracts3.Flush`

- `get(_:)`: `GET /_flush`
- `callAsFunction(_:)`: `POST /_flush`
- `get(index:_:)`: `GET /{index}/_flush`
- `callAsFunction(index:_:)`: `POST /{index}/_flush`

### `ElasticElasticsearchContracts3.Forcemerge`

- `callAsFunction(_:)`: `POST /_forcemerge`

### `ElasticElasticsearchContracts3.IndexTemplate`

- `get(name:_:)`: `GET /_index_template/{name}`
- `post(name:_:_:)`: `POST /_index_template/{name}`
- `replace(name:_:_:)`: `PUT /_index_template/{name}`
- `delete(name:_:)`: `DELETE /_index_template/{name}`
- `head(name:_:)`: `HEAD /_index_template/{name}`
- `get(_:)`: `GET /_index_template`

### `ElasticElasticsearchContracts3.IndexTemplate.Simulate`

- `callAsFunction(_:_:)`: `POST /_index_template/_simulate`
- `callAsFunction(name:_:_:)`: `POST /_index_template/_simulate/{name}`

### `ElasticElasticsearchContracts3.IndexTemplate.SimulateIndex`

- `callAsFunction(name:_:_:)`: `POST /_index_template/_simulate_index/{name}`

### `ElasticElasticsearchContracts3.Lifecycle.Explain`

- `get(index:_:)`: `GET /{index}/_lifecycle/explain`

### `ElasticElasticsearchContracts3.Lifecycle.Stats`

- `get()`: `GET /_lifecycle/stats`

### `ElasticElasticsearchContracts3.Mapping`

- `get(_:)`: `GET /_mapping`
- `get(index:_:)`: `GET /{index}/_mapping`
- `create(index:_:_:)`: `POST /{index}/_mapping`
- `replace(index:_:_:)`: `PUT /{index}/_mapping`

### `ElasticElasticsearchContracts3.Mapping.Field`

- `get(fields:_:)`: `GET /_mapping/field/{fields}`
- `get(index:fields:_:)`: `GET /{index}/_mapping/field/{fields}`

### `ElasticElasticsearchContracts3.Migration.Deprecations`

- `get()`: `GET /_migration/deprecations`
- `get(index:)`: `GET /{index}/_migration/deprecations`

### `ElasticElasticsearchContracts3.Migration.Reindex`

- `cancel(index:)`: `POST /_migration/reindex/{index}/_cancel`
- `callAsFunction(_:)`: `POST /_migration/reindex`

### `ElasticElasticsearchContracts3.Migration.Reindex.Status`

- `get(index:)`: `GET /_migration/reindex/{index}/_status`

### `ElasticElasticsearchContracts3.Migration.SystemFeatures`

- `get()`: `GET /_migration/system_features`
- `callAsFunction()`: `POST /_migration/system_features`

### `ElasticElasticsearchContracts3.Recovery`

- `get(_:)`: `GET /_recovery`
- `get(index:_:)`: `GET /{index}/_recovery`

### `ElasticElasticsearchContracts3.Refresh`

- `get(_:)`: `GET /_refresh`
- `callAsFunction(_:)`: `POST /_refresh`
- `get(index:_:)`: `GET /{index}/_refresh`
- `callAsFunction(index:_:)`: `POST /{index}/_refresh`

### `ElasticElasticsearchContracts3.ReloadSearchAnalyzers`

- `get(index:_:)`: `GET /{index}/_reload_search_analyzers`
- `callAsFunction(index:_:)`: `POST /{index}/_reload_search_analyzers`

### `ElasticElasticsearchContracts3.Resolve.Cluster`

- `get(_:)`: `GET /_resolve/cluster`
- `get(name:_:)`: `GET /_resolve/cluster/{name}`

### `ElasticElasticsearchContracts3.Resolve.Index`

- `get(name:_:)`: `GET /_resolve/index/{name}`
- `update(name:_:_:)`: `POST /_resolve/index/{name}`

### `ElasticElasticsearchContracts3.Rollover`

- `callAsFunction(alias:_:_:)`: `POST /{alias}/_rollover`
- `callAsFunction(alias:newIndex:_:_:)`: `POST /{alias}/_rollover/{newIndex}`

### `ElasticElasticsearchContracts3.Segments`

- `get(_:)`: `GET /_segments`
- `get(index:_:)`: `GET /{index}/_segments`

### `ElasticElasticsearchContracts3.Settings`

- `get(_:)`: `GET /_settings`
- `replace(_:_:)`: `PUT /_settings`
- `get(index:_:)`: `GET /{index}/_settings`
- `replace(index:_:_:)`: `PUT /{index}/_settings`
- `get(index:name:_:)`: `GET /{index}/_settings/{name}`
- `get(name:_:)`: `GET /_settings/{name}`

### `ElasticElasticsearchContracts3.ShardStores`

- `get(_:)`: `GET /_shard_stores`
- `get(index:_:)`: `GET /{index}/_shard_stores`

### `ElasticElasticsearchContracts3.Shrink`

- `callAsFunction(index:target:_:_:)`: `POST /{index}/_shrink/{target}`
- `put(index:target:_:_:)`: `PUT /{index}/_shrink/{target}`

### `ElasticElasticsearchContracts3.Split`

- `callAsFunction(index:target:_:_:)`: `POST /{index}/_split/{target}`
- `put(index:target:_:_:)`: `PUT /{index}/_split/{target}`

### `ElasticElasticsearchContracts3.Stats`

- `get(_:)`: `GET /_stats`
- `get(metric:_:)`: `GET /_stats/{metric}`
- `get(index:_:)`: `GET /{index}/_stats`
- `get(index:metric:_:)`: `GET /{index}/_stats/{metric}`

### `ElasticElasticsearchContracts3.Template`

- `get(name:_:)`: `GET /_template/{name}`
- `callAsFunction(name:_:_:)`: `POST /_template/{name}`
- `put(name:_:_:)`: `PUT /_template/{name}`
- `delete(name:_:)`: `DELETE /_template/{name}`
- `head(name:_:)`: `HEAD /_template/{name}`
- `get(_:)`: `GET /_template`

### `ElasticElasticsearchContracts3.Validate.Query`

- `get(_:_:)`: `GET /_validate/query`
- `callAsFunction(_:_:)`: `POST /_validate/query`
- `get(index:_:_:)`: `GET /{index}/_validate/query`
- `callAsFunction(index:_:_:)`: `POST /{index}/_validate/query`

### `ElasticElasticsearchContracts4.Inference`

- `get(inferenceId:)`: `GET /_inference/{inferenceId}`
- `callAsFunction(inferenceId:_:_:)`: `POST /_inference/{inferenceId}`
- `replace(inferenceId:_:_:)`: `PUT /_inference/{inferenceId}`
- `delete(inferenceId:_:)`: `DELETE /_inference/{inferenceId}`
- `get(taskType:inferenceId:)`: `GET /_inference/{taskType}/{inferenceId}`
- `callAsFunction(taskType:inferenceId:_:_:)`: `POST /_inference/{taskType}/{inferenceId}`
- `replace(taskType:inferenceId:_:_:)`: `PUT /_inference/{taskType}/{inferenceId}`
- `delete(taskType:inferenceId:_:)`: `DELETE /_inference/{taskType}/{inferenceId}`
- `get()`: `GET /_inference`
- `replace(taskType:ai21InferenceId:_:_:)`: `PUT /_inference/{taskType}/{ai21InferenceId}`
- `replace(taskType:alibabacloudInferenceId:_:_:)`: `PUT /_inference/{taskType}/{alibabacloudInferenceId}`
- `replace(taskType:amazonbedrockInferenceId:_:_:)`: `PUT /_inference/{taskType}/{amazonbedrockInferenceId}`
- `replace(taskType:amazonsagemakerInferenceId:_:_:)`: `PUT /_inference/{taskType}/{amazonsagemakerInferenceId}`
- `replace(taskType:anthropicInferenceId:_:_:)`: `PUT /_inference/{taskType}/{anthropicInferenceId}`
- `replace(taskType:azureaistudioInferenceId:_:_:)`: `PUT /_inference/{taskType}/{azureaistudioInferenceId}`
- `replace(taskType:azureopenaiInferenceId:_:_:)`: `PUT /_inference/{taskType}/{azureopenaiInferenceId}`
- `replace(taskType:cohereInferenceId:_:_:)`: `PUT /_inference/{taskType}/{cohereInferenceId}`
- `replace(taskType:contextualaiInferenceId:_:_:)`: `PUT /_inference/{taskType}/{contextualaiInferenceId}`
- `replace(taskType:customInferenceId:_:)`: `PUT /_inference/{taskType}/{customInferenceId}`
- `replace(taskType:deepseekInferenceId:_:_:)`: `PUT /_inference/{taskType}/{deepseekInferenceId}`
- `replace(taskType:elasticsearchInferenceId:_:_:)`: `PUT /_inference/{taskType}/{elasticsearchInferenceId}`
- `replace(taskType:elserInferenceId:_:_:)`: `PUT /_inference/{taskType}/{elserInferenceId}`
- `replace(taskType:fireworksaiInferenceId:_:_:)`: `PUT /_inference/{taskType}/{fireworksaiInferenceId}`
- `replace(taskType:googleaistudioInferenceId:_:_:)`: `PUT /_inference/{taskType}/{googleaistudioInferenceId}`
- `replace(taskType:googlevertexaiInferenceId:_:_:)`: `PUT /_inference/{taskType}/{googlevertexaiInferenceId}`
- `replace(taskType:groqInferenceId:_:_:)`: `PUT /_inference/{taskType}/{groqInferenceId}`
- `replace(taskType:huggingfaceInferenceId:_:_:)`: `PUT /_inference/{taskType}/{huggingfaceInferenceId}`
- `replace(taskType:jinaaiInferenceId:_:_:)`: `PUT /_inference/{taskType}/{jinaaiInferenceId}`
- `replace(taskType:llamaInferenceId:_:_:)`: `PUT /_inference/{taskType}/{llamaInferenceId}`
- `replace(taskType:mistralInferenceId:_:_:)`: `PUT /_inference/{taskType}/{mistralInferenceId}`
- `replace(taskType:nvidiaInferenceId:_:_:)`: `PUT /_inference/{taskType}/{nvidiaInferenceId}`
- `replace(taskType:openaiInferenceId:_:_:)`: `PUT /_inference/{taskType}/{openaiInferenceId}`
- `replace(taskType:openshiftaiInferenceId:_:_:)`: `PUT /_inference/{taskType}/{openshiftaiInferenceId}`
- `replace(taskType:voyageaiInferenceId:_:_:)`: `PUT /_inference/{taskType}/{voyageaiInferenceId}`
- `replace(taskType:watsonxInferenceId:_:_:)`: `PUT /_inference/{taskType}/{watsonxInferenceId}`

### `ElasticElasticsearchContracts4.Inference.All`

- `get(taskType:)`: `GET /_inference/{taskType}/_all`

### `ElasticElasticsearchContracts4.Inference.ChatCompletion`

- `callAsFunction(inferenceId:_:_:)`: `POST /_inference/chat_completion/{inferenceId}`
- `stream(inferenceId:_:_:)`: `POST /_inference/chat_completion/{inferenceId}/_stream`

### `ElasticElasticsearchContracts4.Inference.Completion`

- `callAsFunction(inferenceId:_:_:)`: `POST /_inference/completion/{inferenceId}`
- `stream(inferenceId:_:_:)`: `POST /_inference/completion/{inferenceId}/_stream`

### `ElasticElasticsearchContracts4.Inference.Decision`

- `callAsFunction(inferenceId:_:_:)`: `POST /_inference/decision/{inferenceId}`

### `ElasticElasticsearchContracts4.Inference.DocumentExtraction`

- `callAsFunction(inferenceId:_:_:)`: `POST /_inference/document_extraction/{inferenceId}`

### `ElasticElasticsearchContracts4.Inference.EmbeddingValue`

- `callAsFunction(inferenceId:_:_:)`: `POST /_inference/embedding/{inferenceId}`

### `ElasticElasticsearchContracts4.Inference.RegionPolicy`

- `get()`: `GET /_inference/_region_policy`
- `replace(_:_:)`: `PUT /_inference/_region_policy`
- `delete()`: `DELETE /_inference/_region_policy`

### `ElasticElasticsearchContracts4.Inference.Rerank`

- `callAsFunction(inferenceId:_:_:)`: `POST /_inference/rerank/{inferenceId}`

### `ElasticElasticsearchContracts4.Inference.SparseEmbedding`

- `callAsFunction(inferenceId:_:_:)`: `POST /_inference/sparse_embedding/{inferenceId}`

### `ElasticElasticsearchContracts4.Inference.TextEmbedding`

- `callAsFunction(inferenceId:_:_:)`: `POST /_inference/text_embedding/{inferenceId}`

### `ElasticElasticsearchContracts4.Inference.Update`

- `replace(inferenceId:_:_:)`: `PUT /_inference/{inferenceId}/_update`
- `replace(taskType:inferenceId:_:_:)`: `PUT /_inference/{taskType}/{inferenceId}/_update`

### `ElasticElasticsearchContracts4.Ingest.Geoip.Database`

- `get(id:)`: `GET /_ingest/geoip/database/{id}`
- `replace(id:_:_:)`: `PUT /_ingest/geoip/database/{id}`
- `delete(id:_:)`: `DELETE /_ingest/geoip/database/{id}`
- `get()`: `GET /_ingest/geoip/database`

### `ElasticElasticsearchContracts4.Ingest.Geoip.Stats`

- `get()`: `GET /_ingest/geoip/stats`

### `ElasticElasticsearchContracts4.Ingest.IpLocation.Database`

- `get(id:)`: `GET /_ingest/ip_location/database/{id}`
- `replace(id:_:_:)`: `PUT /_ingest/ip_location/database/{id}`
- `delete(id:_:)`: `DELETE /_ingest/ip_location/database/{id}`
- `get()`: `GET /_ingest/ip_location/database`

### `ElasticElasticsearchContracts4.Ingest.Pipeline`

- `get(id:_:)`: `GET /_ingest/pipeline/{id}`
- `replace(id:_:_:)`: `PUT /_ingest/pipeline/{id}`
- `delete(id:_:)`: `DELETE /_ingest/pipeline/{id}`
- `get(_:)`: `GET /_ingest/pipeline`

### `ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate`

- `get(_:_:)`: `GET /_ingest/pipeline/_simulate`
- `callAsFunction(_:_:)`: `POST /_ingest/pipeline/_simulate`
- `get(id:_:_:)`: `GET /_ingest/pipeline/{id}/_simulate`
- `callAsFunction(id:_:_:)`: `POST /_ingest/pipeline/{id}/_simulate`

### `ElasticElasticsearchContracts4.Ingest.Processor.Grok`

- `get()`: `GET /_ingest/processor/grok`

### `ElasticElasticsearchContracts4.Ingest.Simulate`

- `get(_:_:)`: `GET /_ingest/_simulate`
- `callAsFunction(_:_:)`: `POST /_ingest/_simulate`
- `get(index:_:_:)`: `GET /_ingest/{index}/_simulate`
- `callAsFunction(index:_:_:)`: `POST /_ingest/{index}/_simulate`

### `ElasticElasticsearchContracts4.KnnEval`

- `get(index:_:_:)`: `GET /{index}/_knn_eval`
- `callAsFunction(index:_:_:)`: `POST /{index}/_knn_eval`

### `ElasticElasticsearchContracts4.License`

- `get(_:)`: `GET /_license`
- `create(_:_:)`: `POST /_license`
- `replace(_:_:)`: `PUT /_license`
- `delete(_:)`: `DELETE /_license`

### `ElasticElasticsearchContracts4.License.BasicStatus`

- `get()`: `GET /_license/basic_status`

### `ElasticElasticsearchContracts4.License.StartBasic`

- `callAsFunction(_:)`: `POST /_license/start_basic`

### `ElasticElasticsearchContracts4.License.StartTrial`

- `callAsFunction(_:)`: `POST /_license/start_trial`

### `ElasticElasticsearchContracts4.License.TrialStatus`

- `get()`: `GET /_license/trial_status`

### `ElasticElasticsearchContracts4.Logstash.Pipeline`

- `get(id:)`: `GET /_logstash/pipeline/{id}`
- `replace(id:_:)`: `PUT /_logstash/pipeline/{id}`
- `delete(id:)`: `DELETE /_logstash/pipeline/{id}`
- `get()`: `GET /_logstash/pipeline`

### `ElasticElasticsearchContracts4.Mget`

- `get(_:_:)`: `GET /_mget`
- `callAsFunction(_:_:)`: `POST /_mget`
- `get(index:_:_:)`: `GET /{index}/_mget`
- `callAsFunction(index:_:_:)`: `POST /{index}/_mget`

### `ElasticElasticsearchContracts5.Ml.AnomalyDetectors`

- `close(jobId:_:_:)`: `POST /_ml/anomaly_detectors/{jobId}/_close`
- `get(jobId:_:)`: `GET /_ml/anomaly_detectors/{jobId}`
- `replace(jobId:_:_:)`: `PUT /_ml/anomaly_detectors/{jobId}`
- `delete(jobId:_:)`: `DELETE /_ml/anomaly_detectors/{jobId}`
- `flush(jobId:_:_:)`: `POST /_ml/anomaly_detectors/{jobId}/_flush`
- `get(_:)`: `GET /_ml/anomaly_detectors`
- `open(jobId:_:_:)`: `POST /_ml/anomaly_detectors/{jobId}/_open`
- `data(jobId:_:_:)`: `POST /_ml/anomaly_detectors/{jobId}/_data`
- `reset(jobId:_:)`: `POST /_ml/anomaly_detectors/{jobId}/_reset`
- `update(jobId:_:)`: `POST /_ml/anomaly_detectors/{jobId}/_update`

### `ElasticElasticsearchContracts5.Ml.AnomalyDetectors.EstimateModelMemory`

- `callAsFunction(_:)`: `POST /_ml/anomaly_detectors/_estimate_model_memory`

### `ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast`

- `callAsFunction(jobId:_:_:)`: `POST /_ml/anomaly_detectors/{jobId}/_forecast`
- `delete(jobId:_:)`: `DELETE /_ml/anomaly_detectors/{jobId}/_forecast`
- `delete(jobId:forecastId:_:)`: `DELETE /_ml/anomaly_detectors/{jobId}/_forecast/{forecastId}`

### `ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots`

- `get(jobId:snapshotId:_:_:)`: `GET /_ml/anomaly_detectors/{jobId}/model_snapshots/{snapshotId}`
- `update(jobId:snapshotId:_:_:)`: `POST /_ml/anomaly_detectors/{jobId}/model_snapshots/{snapshotId}`
- `delete(jobId:snapshotId:)`: `DELETE /_ml/anomaly_detectors/{jobId}/model_snapshots/{snapshotId}`
- `get(jobId:_:_:)`: `GET /_ml/anomaly_detectors/{jobId}/model_snapshots`
- `create(jobId:_:_:)`: `POST /_ml/anomaly_detectors/{jobId}/model_snapshots`
- `revert(jobId:snapshotId:_:_:)`: `POST /_ml/anomaly_detectors/{jobId}/model_snapshots/{snapshotId}/_revert`
- `update(jobId:snapshotId:_:)`: `POST /_ml/anomaly_detectors/{jobId}/model_snapshots/{snapshotId}/_update`

### `ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Upgrade`

- `callAsFunction(jobId:snapshotId:_:)`: `POST /_ml/anomaly_detectors/{jobId}/model_snapshots/{snapshotId}/_upgrade`

### `ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Upgrade.Stats`

- `get(jobId:snapshotId:_:)`: `GET /_ml/anomaly_detectors/{jobId}/model_snapshots/{snapshotId}/_upgrade/_stats`

### `ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets`

- `get(jobId:timestamp:_:_:)`: `GET /_ml/anomaly_detectors/{jobId}/results/buckets/{timestamp}`
- `update(jobId:timestamp:_:_:)`: `POST /_ml/anomaly_detectors/{jobId}/results/buckets/{timestamp}`
- `get(jobId:_:_:)`: `GET /_ml/anomaly_detectors/{jobId}/results/buckets`
- `create(jobId:_:_:)`: `POST /_ml/anomaly_detectors/{jobId}/results/buckets`

### `ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories`

- `get(jobId:categoryId:_:_:)`: `GET /_ml/anomaly_detectors/{jobId}/results/categories/{categoryId}`
- `update(jobId:categoryId:_:_:)`: `POST /_ml/anomaly_detectors/{jobId}/results/categories/{categoryId}`
- `get(jobId:_:_:)`: `GET /_ml/anomaly_detectors/{jobId}/results/categories`
- `create(jobId:_:_:)`: `POST /_ml/anomaly_detectors/{jobId}/results/categories`

### `ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers`

- `get(jobId:_:_:)`: `GET /_ml/anomaly_detectors/{jobId}/results/influencers`
- `create(jobId:_:_:)`: `POST /_ml/anomaly_detectors/{jobId}/results/influencers`

### `ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets`

- `get(jobId:_:_:)`: `GET /_ml/anomaly_detectors/{jobId}/results/overall_buckets`
- `create(jobId:_:_:)`: `POST /_ml/anomaly_detectors/{jobId}/results/overall_buckets`

### `ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records`

- `get(jobId:_:_:)`: `GET /_ml/anomaly_detectors/{jobId}/results/records`
- `create(jobId:_:_:)`: `POST /_ml/anomaly_detectors/{jobId}/results/records`

### `ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Stats`

- `get(_:)`: `GET /_ml/anomaly_detectors/_stats`
- `get(jobId:_:)`: `GET /_ml/anomaly_detectors/{jobId}/_stats`

### `ElasticElasticsearchContracts5.Ml.Calendars`

- `get(calendarId:_:_:)`: `GET /_ml/calendars/{calendarId}`
- `post(calendarId:_:_:)`: `POST /_ml/calendars/{calendarId}`
- `replace(calendarId:_:)`: `PUT /_ml/calendars/{calendarId}`
- `delete(calendarId:)`: `DELETE /_ml/calendars/{calendarId}`
- `get(_:_:)`: `GET /_ml/calendars`
- `create(_:_:)`: `POST /_ml/calendars`

### `ElasticElasticsearchContracts5.Ml.Calendars.Events`

- `delete(calendarId:eventId:)`: `DELETE /_ml/calendars/{calendarId}/events/{eventId}`
- `get(calendarId:_:)`: `GET /_ml/calendars/{calendarId}/events`
- `create(calendarId:_:)`: `POST /_ml/calendars/{calendarId}/events`

### `ElasticElasticsearchContracts5.Ml.Calendars.Jobs`

- `replace(calendarId:jobId:)`: `PUT /_ml/calendars/{calendarId}/jobs/{jobId}`
- `delete(calendarId:jobId:)`: `DELETE /_ml/calendars/{calendarId}/jobs/{jobId}`

### `ElasticElasticsearchContracts5.Ml.DataFrame.Analytics`

- `get(id:_:)`: `GET /_ml/data_frame/analytics/{id}`
- `replace(id:_:)`: `PUT /_ml/data_frame/analytics/{id}`
- `delete(id:_:)`: `DELETE /_ml/data_frame/analytics/{id}`
- `get(_:)`: `GET /_ml/data_frame/analytics`
- `start(id:_:_:)`: `POST /_ml/data_frame/analytics/{id}/_start`
- `stop(id:_:_:)`: `POST /_ml/data_frame/analytics/{id}/_stop`
- `update(id:_:)`: `POST /_ml/data_frame/analytics/{id}/_update`

### `ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain`

- `get(_:)`: `GET /_ml/data_frame/analytics/_explain`
- `callAsFunction(_:)`: `POST /_ml/data_frame/analytics/_explain`
- `get(id:_:)`: `GET /_ml/data_frame/analytics/{id}/_explain`
- `callAsFunction(id:_:)`: `POST /_ml/data_frame/analytics/{id}/_explain`

### `ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview`

- `get(_:)`: `GET /_ml/data_frame/analytics/_preview`
- `callAsFunction(_:)`: `POST /_ml/data_frame/analytics/_preview`
- `get(id:_:)`: `GET /_ml/data_frame/analytics/{id}/_preview`
- `callAsFunction(id:_:)`: `POST /_ml/data_frame/analytics/{id}/_preview`

### `ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Stats`

- `get(_:)`: `GET /_ml/data_frame/analytics/_stats`
- `get(id:_:)`: `GET /_ml/data_frame/analytics/{id}/_stats`

### `ElasticElasticsearchContracts5.Ml.DataFrame.Evaluate`

- `callAsFunction(_:)`: `POST /_ml/data_frame/_evaluate`

### `ElasticElasticsearchContracts5.Ml.Datafeeds`

- `get(datafeedId:_:)`: `GET /_ml/datafeeds/{datafeedId}`
- `replace(datafeedId:_:_:)`: `PUT /_ml/datafeeds/{datafeedId}`
- `delete(datafeedId:_:)`: `DELETE /_ml/datafeeds/{datafeedId}`
- `get(_:)`: `GET /_ml/datafeeds`
- `start(datafeedId:_:_:)`: `POST /_ml/datafeeds/{datafeedId}/_start`
- `stop(datafeedId:_:_:)`: `POST /_ml/datafeeds/{datafeedId}/_stop`
- `update(datafeedId:_:_:)`: `POST /_ml/datafeeds/{datafeedId}/_update`

### `ElasticElasticsearchContracts5.Ml.Datafeeds.Preview`

- `list(datafeedId:_:_:)`: `GET /_ml/datafeeds/{datafeedId}/_preview`
- `callAsFunction(datafeedId:_:_:)`: `POST /_ml/datafeeds/{datafeedId}/_preview`
- `list(_:_:)`: `GET /_ml/datafeeds/_preview`
- `callAsFunction(_:_:)`: `POST /_ml/datafeeds/_preview`

### `ElasticElasticsearchContracts5.Ml.Datafeeds.Stats`

- `get(datafeedId:_:)`: `GET /_ml/datafeeds/{datafeedId}/_stats`
- `get(_:)`: `GET /_ml/datafeeds/_stats`

### `ElasticElasticsearchContracts5.Ml.DeleteExpiredData`

- `delete(jobId:_:_:)`: `DELETE /_ml/_delete_expired_data/{jobId}`
- `delete(_:_:)`: `DELETE /_ml/_delete_expired_data`

### `ElasticElasticsearchContracts5.Ml.Filters`

- `get(filterId:_:)`: `GET /_ml/filters/{filterId}`
- `replace(filterId:_:)`: `PUT /_ml/filters/{filterId}`
- `delete(filterId:)`: `DELETE /_ml/filters/{filterId}`
- `get(_:)`: `GET /_ml/filters`
- `update(filterId:_:)`: `POST /_ml/filters/{filterId}/_update`

### `ElasticElasticsearchContracts5.Ml.Info`

- `get()`: `GET /_ml/info`

### `ElasticElasticsearchContracts5.Ml.Memory.Stats`

- `get(_:)`: `GET /_ml/memory/_stats`
- `get(nodeId:_:)`: `GET /_ml/memory/{nodeId}/_stats`

### `ElasticElasticsearchContracts5.Ml.SetUpgradeMode`

- `callAsFunction(_:)`: `POST /_ml/set_upgrade_mode`

### `ElasticElasticsearchContracts5.Ml.TrainedModels`

- `get(modelId:_:)`: `GET /_ml/trained_models/{modelId}`
- `replace(modelId:_:_:)`: `PUT /_ml/trained_models/{modelId}`
- `delete(modelId:_:)`: `DELETE /_ml/trained_models/{modelId}`
- `get(_:)`: `GET /_ml/trained_models`
- `infer(modelId:_:_:)`: `POST /_ml/trained_models/{modelId}/_infer`

### `ElasticElasticsearchContracts5.Ml.TrainedModels.Definition`

- `replace(modelId:part:_:)`: `PUT /_ml/trained_models/{modelId}/definition/{part}`

### `ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Cache.Clear`

- `callAsFunction(modelId:)`: `POST /_ml/trained_models/{modelId}/deployment/cache/_clear`

### `ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start`

- `callAsFunction(modelId:_:_:)`: `POST /_ml/trained_models/{modelId}/deployment/_start`

### `ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Stop`

- `callAsFunction(modelId:_:_:)`: `POST /_ml/trained_models/{modelId}/deployment/_stop`

### `ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Update`

- `create(modelId:_:_:)`: `POST /_ml/trained_models/{modelId}/deployment/_update`

### `ElasticElasticsearchContracts5.Ml.TrainedModels.ModelAliases`

- `replace(modelId:modelAlias:_:)`: `PUT /_ml/trained_models/{modelId}/model_aliases/{modelAlias}`
- `delete(modelId:modelAlias:)`: `DELETE /_ml/trained_models/{modelId}/model_aliases/{modelAlias}`

### `ElasticElasticsearchContracts5.Ml.TrainedModels.Stats`

- `get(modelId:_:)`: `GET /_ml/trained_models/{modelId}/_stats`
- `get(_:)`: `GET /_ml/trained_models/_stats`

### `ElasticElasticsearchContracts5.Ml.TrainedModels.Vocabulary`

- `replace(modelId:_:)`: `PUT /_ml/trained_models/{modelId}/vocabulary`

### `ElasticElasticsearchContracts5.Msearch`

- `get(_:_:)`: `GET /_msearch`
- `callAsFunction(_:_:)`: `POST /_msearch`
- `get(index:_:_:)`: `GET /{index}/_msearch`
- `callAsFunction(index:_:_:)`: `POST /{index}/_msearch`

### `ElasticElasticsearchContracts5.Msearch.Template`

- `get(_:_:)`: `GET /_msearch/template`
- `callAsFunction(_:_:)`: `POST /_msearch/template`
- `get(index:_:_:)`: `GET /{index}/_msearch/template`
- `callAsFunction(index:_:_:)`: `POST /{index}/_msearch/template`

### `ElasticElasticsearchContracts5.Mtermvectors`

- `get(_:_:)`: `GET /_mtermvectors`
- `callAsFunction(_:_:)`: `POST /_mtermvectors`
- `get(index:_:_:)`: `GET /{index}/_mtermvectors`
- `callAsFunction(index:_:_:)`: `POST /{index}/_mtermvectors`

### `ElasticElasticsearchContracts6.Application.Analytics`

- `get(name:)`: `GET /_application/analytics/{name}`
- `replace(name:)`: `PUT /_application/analytics/{name}`
- `delete(name:)`: `DELETE /_application/analytics/{name}`
- `get()`: `GET /_application/analytics`

### `ElasticElasticsearchContracts6.Application.Analytics.Event`

- `update(collectionName:eventType:_:_:)`: `POST /_application/analytics/{collectionName}/event/{eventType}`

### `ElasticElasticsearchContracts6.Application.SearchApplication`

- `get(name:)`: `GET /_application/search_application/{name}`
- `replace(name:_:_:)`: `PUT /_application/search_application/{name}`
- `delete(name:)`: `DELETE /_application/search_application/{name}`
- `get(_:)`: `GET /_application/search_application`
- `renderQuery(name:_:)`: `POST /_application/search_application/{name}/_render_query`

### `ElasticElasticsearchContracts6.Application.SearchApplication.Search`

- `get(name:_:_:)`: `GET /_application/search_application/{name}/_search`
- `callAsFunction(name:_:_:)`: `POST /_application/search_application/{name}/_search`

### `ElasticElasticsearchContracts6.Mvt`

- `get(index:field:zoom:x:y:_:_:)`: `GET /{index}/_mvt/{field}/{zoom}/{x}/{y}`
- `callAsFunction(index:field:zoom:x:y:_:_:)`: `POST /{index}/_mvt/{field}/{zoom}/{x}/{y}`

### `ElasticElasticsearchContracts6.Nodes`

- `get(_:)`: `GET /_nodes`
- `get(nodeId:_:)`: `GET /_nodes/{nodeId}`
- `get(metric:_:)`: `GET /_nodes/{metric}`
- `get(nodeId:metric:_:)`: `GET /_nodes/{nodeId}/{metric}`
- `reloadSecureSettingsNodeId(nodeId:_:_:)`: `POST /_nodes/{nodeId}/reload_secure_settings`

### `ElasticElasticsearchContracts6.Nodes.HotThreads`

- `get(_:)`: `GET /_nodes/hot_threads`
- `get(nodeId:_:)`: `GET /_nodes/{nodeId}/hot_threads`

### `ElasticElasticsearchContracts6.Nodes.ReloadSecureSettings`

- `callAsFunction(_:_:)`: `POST /_nodes/reload_secure_settings`

### `ElasticElasticsearchContracts6.Nodes.RepositoriesMetering`

- `delete(nodeId:maxArchiveVersion:)`: `DELETE /_nodes/{nodeId}/_repositories_metering/{maxArchiveVersion}`
- `get(nodeId:)`: `GET /_nodes/{nodeId}/_repositories_metering`

### `ElasticElasticsearchContracts6.Nodes.Stats`

- `get(_:)`: `GET /_nodes/stats`
- `get(nodeId:_:)`: `GET /_nodes/{nodeId}/stats`
- `get(metric:_:)`: `GET /_nodes/stats/{metric}`
- `get(nodeId:metric:_:)`: `GET /_nodes/{nodeId}/stats/{metric}`
- `get(metric:indexMetric:_:)`: `GET /_nodes/stats/{metric}/{indexMetric}`
- `get(nodeId:metric:indexMetric:_:)`: `GET /_nodes/{nodeId}/stats/{metric}/{indexMetric}`

### `ElasticElasticsearchContracts6.Nodes.Usage`

- `get(_:)`: `GET /_nodes/usage`
- `get(nodeId:_:)`: `GET /_nodes/{nodeId}/usage`
- `get(metric:_:)`: `GET /_nodes/usage/{metric}`
- `get(nodeId:metric:_:)`: `GET /_nodes/{nodeId}/usage/{metric}`

### `ElasticElasticsearchContracts6.Prometheus.Api.V1.Label.Values`

- `get(name:_:)`: `GET /_prometheus/api/v1/label/{name}/values`
- `get(index:name:_:)`: `GET /_prometheus/{index}/api/v1/label/{name}/values`

### `ElasticElasticsearchContracts6.Prometheus.Api.V1.Labels`

- `get(_:)`: `GET /_prometheus/api/v1/labels`
- `callAsFunction(_:)`: `POST /_prometheus/api/v1/labels`
- `get(index:_:)`: `GET /_prometheus/{index}/api/v1/labels`
- `callAsFunction(index:_:)`: `POST /_prometheus/{index}/api/v1/labels`

### `ElasticElasticsearchContracts6.Prometheus.Api.V1.Metadata`

- `get(_:)`: `GET /_prometheus/api/v1/metadata`
- `get(index:_:)`: `GET /_prometheus/{index}/api/v1/metadata`

### `ElasticElasticsearchContracts6.Prometheus.Api.V1.Query`

- `get(_:)`: `GET /_prometheus/api/v1/query`
- `callAsFunction(_:)`: `POST /_prometheus/api/v1/query`
- `get(index:_:)`: `GET /_prometheus/{index}/api/v1/query`
- `callAsFunction(index:_:)`: `POST /_prometheus/{index}/api/v1/query`

### `ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryExemplars`

- `get(_:)`: `GET /_prometheus/api/v1/query_exemplars`
- `callAsFunction(_:)`: `POST /_prometheus/api/v1/query_exemplars`
- `get(index:_:)`: `GET /_prometheus/{index}/api/v1/query_exemplars`
- `callAsFunction(index:_:)`: `POST /_prometheus/{index}/api/v1/query_exemplars`

### `ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryRange`

- `get(_:)`: `GET /_prometheus/api/v1/query_range`
- `callAsFunction(_:)`: `POST /_prometheus/api/v1/query_range`
- `get(index:_:)`: `GET /_prometheus/{index}/api/v1/query_range`
- `callAsFunction(index:_:)`: `POST /_prometheus/{index}/api/v1/query_range`

### `ElasticElasticsearchContracts6.Prometheus.Api.V1.Series`

- `get(_:)`: `GET /_prometheus/api/v1/series`
- `callAsFunction(_:)`: `POST /_prometheus/api/v1/series`
- `get(index:_:)`: `GET /_prometheus/{index}/api/v1/series`
- `callAsFunction(index:_:)`: `POST /_prometheus/{index}/api/v1/series`

### `ElasticElasticsearchContracts6.Prometheus.Api.V1.Status.Buildinfo`

- `get()`: `GET /_prometheus/api/v1/status/buildinfo`
- `get(index:)`: `GET /_prometheus/{index}/api/v1/status/buildinfo`

### `ElasticElasticsearchContracts6.Prometheus.Api.V1.Write`

- `callAsFunction(_:)`: `POST /_prometheus/api/v1/write`

### `ElasticElasticsearchContracts6.Prometheus.Metrics.Api.V1.Write`

- `callAsFunction(dataset:_:)`: `POST /_prometheus/metrics/{dataset}/api/v1/write`
- `callAsFunction(dataset:namespace:_:)`: `POST /_prometheus/metrics/{dataset}/{namespace}/api/v1/write`

### `ElasticElasticsearchContracts6.QueryRules`

- `get(rulesetId:)`: `GET /_query_rules/{rulesetId}`
- `replace(rulesetId:_:)`: `PUT /_query_rules/{rulesetId}`
- `delete(rulesetId:)`: `DELETE /_query_rules/{rulesetId}`
- `get(_:)`: `GET /_query_rules`
- `test(rulesetId:_:)`: `POST /_query_rules/{rulesetId}/_test`

### `ElasticElasticsearchContracts6.QueryRules.Rule`

- `get(rulesetId:ruleId:)`: `GET /_query_rules/{rulesetId}/_rule/{ruleId}`
- `replace(rulesetId:ruleId:_:)`: `PUT /_query_rules/{rulesetId}/_rule/{ruleId}`
- `delete(rulesetId:ruleId:)`: `DELETE /_query_rules/{rulesetId}/_rule/{ruleId}`

### `ElasticElasticsearchContracts6.RankEval`

- `get(_:_:)`: `GET /_rank_eval`
- `callAsFunction(_:_:)`: `POST /_rank_eval`
- `get(index:_:_:)`: `GET /{index}/_rank_eval`
- `callAsFunction(index:_:_:)`: `POST /{index}/_rank_eval`

### `ElasticElasticsearchContracts6.Render.Template`

- `get(_:)`: `GET /_render/template`
- `callAsFunction(_:)`: `POST /_render/template`
- `get(id:_:)`: `GET /_render/template/{id}`
- `callAsFunction(id:_:)`: `POST /_render/template/{id}`

### `ElasticElasticsearchContracts6.Rollup.Data`

- `get(id:)`: `GET /_rollup/data/{id}`
- `get()`: `GET /_rollup/data`
- `get(index:)`: `GET /{index}/_rollup/data`

### `ElasticElasticsearchContracts6.Rollup.Job`

- `get(id:)`: `GET /_rollup/job/{id}`
- `replace(id:_:)`: `PUT /_rollup/job/{id}`
- `delete(id:)`: `DELETE /_rollup/job/{id}`
- `get()`: `GET /_rollup/job`
- `start(id:)`: `POST /_rollup/job/{id}/_start`
- `stop(id:_:)`: `POST /_rollup/job/{id}/_stop`

### `ElasticElasticsearchContracts6.RollupSearch`

- `get(index:_:_:)`: `GET /{index}/_rollup_search`
- `callAsFunction(index:_:_:)`: `POST /{index}/_rollup_search`

### `ElasticElasticsearchContracts6.SearchShards`

- `get(_:)`: `GET /_search_shards`
- `callAsFunction(_:)`: `POST /_search_shards`
- `get(index:_:)`: `GET /{index}/_search_shards`
- `callAsFunction(index:_:)`: `POST /{index}/_search_shards`

### `ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Clear`

- `callAsFunction(_:)`: `POST /_searchable_snapshots/cache/clear`
- `callAsFunction(index:_:)`: `POST /{index}/_searchable_snapshots/cache/clear`

### `ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Stats`

- `get()`: `GET /_searchable_snapshots/cache/stats`
- `get(nodeId:)`: `GET /_searchable_snapshots/{nodeId}/cache/stats`

### `ElasticElasticsearchContracts6.SearchableSnapshots.Stats`

- `get(_:)`: `GET /_searchable_snapshots/stats`
- `get(index:_:)`: `GET /{index}/_searchable_snapshots/stats`

### `ElasticElasticsearchContracts6.Snapshot`

- `mount(repository:snapshot:_:_:)`: `POST /_snapshot/{repository}/{snapshot}/_mount`
- `cleanup(repository:_:)`: `POST /_snapshot/{repository}/_cleanup`
- `get(repository:snapshot:_:)`: `GET /_snapshot/{repository}/{snapshot}`
- `post(repository:snapshot:_:_:)`: `POST /_snapshot/{repository}/{snapshot}`
- `replace(repository:snapshot:_:_:)`: `PUT /_snapshot/{repository}/{snapshot}`
- `delete(repository:snapshot:_:)`: `DELETE /_snapshot/{repository}/{snapshot}`
- `get(repository:_:)`: `GET /_snapshot/{repository}`
- `post(repository:_:_:)`: `POST /_snapshot/{repository}`
- `replace(repository:_:_:)`: `PUT /_snapshot/{repository}`
- `delete(repository:_:)`: `DELETE /_snapshot/{repository}`
- `get(_:)`: `GET /_snapshot`
- `analyze(repository:_:)`: `POST /_snapshot/{repository}/_analyze`
- `verifyIntegrity(repository:_:)`: `POST /_snapshot/{repository}/_verify_integrity`
- `restore(repository:snapshot:_:_:)`: `POST /_snapshot/{repository}/{snapshot}/_restore`
- `verify(repository:_:)`: `POST /_snapshot/{repository}/_verify`

### `ElasticElasticsearchContracts6.Snapshot.Clone`

- `callAsFunction(repository:snapshot:targetSnapshot:_:_:)`: `PUT /_snapshot/{repository}/{snapshot}/_clone/{targetSnapshot}`

### `ElasticElasticsearchContracts6.Snapshot.Status`

- `get(_:)`: `GET /_snapshot/_status`
- `get(repository:_:)`: `GET /_snapshot/{repository}/_status`
- `get(repository:snapshot:_:)`: `GET /_snapshot/{repository}/{snapshot}/_status`

### `ElasticElasticsearchContracts7.Security.ApiKey`

- `clearCache(ids:)`: `POST /_security/api_key/{ids}/_clear_cache`
- `get(_:)`: `GET /_security/api_key`
- `create(_:_:)`: `POST /_security/api_key`
- `replace(_:_:)`: `PUT /_security/api_key`
- `delete(_:)`: `DELETE /_security/api_key`
- `replace(id:_:)`: `PUT /_security/api_key/{id}`

### `ElasticElasticsearchContracts7.Security.ApiKey.BulkUpdate`

- `create(_:)`: `POST /_security/api_key/_bulk_update`

### `ElasticElasticsearchContracts7.Security.ApiKey.Clone`

- `callAsFunction(_:_:)`: `POST /_security/api_key/clone`
- `put(_:_:)`: `PUT /_security/api_key/clone`

### `ElasticElasticsearchContracts7.Security.ApiKey.Grant`

- `callAsFunction(_:_:)`: `POST /_security/api_key/grant`

### `ElasticElasticsearchContracts7.Security.Authenticate`

- `get()`: `GET /_security/_authenticate`

### `ElasticElasticsearchContracts7.Security.CrossCluster.ApiKey`

- `create(_:)`: `POST /_security/cross_cluster/api_key`
- `replace(id:_:)`: `PUT /_security/cross_cluster/api_key/{id}`

### `ElasticElasticsearchContracts7.Security.DelegatePki`

- `callAsFunction(_:)`: `POST /_security/delegate_pki`

### `ElasticElasticsearchContracts7.Security.Enroll.Kibana`

- `get()`: `GET /_security/enroll/kibana`

### `ElasticElasticsearchContracts7.Security.Enroll.Node`

- `get()`: `GET /_security/enroll/node`

### `ElasticElasticsearchContracts7.Security.Oauth2.Token`

- `create(_:)`: `POST /_security/oauth2/token`
- `delete(_:)`: `DELETE /_security/oauth2/token`

### `ElasticElasticsearchContracts7.Security.Oidc.Authenticate`

- `callAsFunction(_:)`: `POST /_security/oidc/authenticate`

### `ElasticElasticsearchContracts7.Security.Oidc.Logout`

- `callAsFunction(_:)`: `POST /_security/oidc/logout`

### `ElasticElasticsearchContracts7.Security.Oidc.Prepare`

- `callAsFunction(_:)`: `POST /_security/oidc/prepare`

### `ElasticElasticsearchContracts7.Security.Privilege`

- `clearCache(application:)`: `POST /_security/privilege/{application}/_clear_cache`
- `get(application:name:)`: `GET /_security/privilege/{application}/{name}`
- `delete(application:name:_:)`: `DELETE /_security/privilege/{application}/{name}`
- `get()`: `GET /_security/privilege`
- `create(_:_:)`: `POST /_security/privilege`
- `replace(_:_:)`: `PUT /_security/privilege`
- `get(application:)`: `GET /_security/privilege/{application}`

### `ElasticElasticsearchContracts7.Security.Privilege.Builtin`

- `get()`: `GET /_security/privilege/_builtin`

### `ElasticElasticsearchContracts7.Security.Profile`

- `get(uid:_:)`: `GET /_security/profile/{uid}`

### `ElasticElasticsearchContracts7.Security.Profile.Activate`

- `callAsFunction(_:)`: `POST /_security/profile/_activate`

### `ElasticElasticsearchContracts7.Security.Profile.Data`

- `create(uid:_:_:)`: `POST /_security/profile/{uid}/_data`
- `replace(uid:_:_:)`: `PUT /_security/profile/{uid}/_data`

### `ElasticElasticsearchContracts7.Security.Profile.Disable`

- `callAsFunction(uid:_:)`: `POST /_security/profile/{uid}/_disable`
- `put(uid:_:)`: `PUT /_security/profile/{uid}/_disable`

### `ElasticElasticsearchContracts7.Security.Profile.Enable`

- `callAsFunction(uid:_:)`: `POST /_security/profile/{uid}/_enable`
- `put(uid:_:)`: `PUT /_security/profile/{uid}/_enable`

### `ElasticElasticsearchContracts7.Security.Profile.HasPrivileges`

- `get(_:)`: `GET /_security/profile/_has_privileges`
- `callAsFunction(_:)`: `POST /_security/profile/_has_privileges`

### `ElasticElasticsearchContracts7.Security.Profile.Suggest`

- `get(_:_:)`: `GET /_security/profile/_suggest`
- `callAsFunction(_:_:)`: `POST /_security/profile/_suggest`

### `ElasticElasticsearchContracts7.Security.Query.ApiKey`

- `get(_:_:)`: `GET /_security/_query/api_key`
- `create(_:_:)`: `POST /_security/_query/api_key`

### `ElasticElasticsearchContracts7.Security.Query.Role`

- `get(_:)`: `GET /_security/_query/role`
- `create(_:)`: `POST /_security/_query/role`

### `ElasticElasticsearchContracts7.Security.Query.User`

- `get(_:_:)`: `GET /_security/_query/user`
- `create(_:_:)`: `POST /_security/_query/user`

### `ElasticElasticsearchContracts7.Security.Realm`

- `clearCache(realms:_:)`: `POST /_security/realm/{realms}/_clear_cache`

### `ElasticElasticsearchContracts7.Security.Role`

- `get(_:)`: `GET /_security/role`
- `create(_:_:)`: `POST /_security/role`
- `delete(_:_:)`: `DELETE /_security/role`
- `clearCache(name:)`: `POST /_security/role/{name}/_clear_cache`
- `get(name:_:)`: `GET /_security/role/{name}`
- `post(name:_:_:)`: `POST /_security/role/{name}`
- `replace(name:_:_:)`: `PUT /_security/role/{name}`
- `delete(name:_:)`: `DELETE /_security/role/{name}`

### `ElasticElasticsearchContracts7.Security.RoleMapping`

- `get(name:)`: `GET /_security/role_mapping/{name}`
- `post(name:_:_:)`: `POST /_security/role_mapping/{name}`
- `replace(name:_:_:)`: `PUT /_security/role_mapping/{name}`
- `delete(name:_:)`: `DELETE /_security/role_mapping/{name}`
- `get()`: `GET /_security/role_mapping`

### `ElasticElasticsearchContracts7.Security.Saml.Authenticate`

- `callAsFunction(_:)`: `POST /_security/saml/authenticate`

### `ElasticElasticsearchContracts7.Security.Saml.CompleteLogout`

- `callAsFunction(_:)`: `POST /_security/saml/complete_logout`

### `ElasticElasticsearchContracts7.Security.Saml.Invalidate`

- `callAsFunction(_:)`: `POST /_security/saml/invalidate`

### `ElasticElasticsearchContracts7.Security.Saml.Logout`

- `callAsFunction(_:)`: `POST /_security/saml/logout`

### `ElasticElasticsearchContracts7.Security.Saml.Metadata`

- `get(realmName:)`: `GET /_security/saml/metadata/{realmName}`

### `ElasticElasticsearchContracts7.Security.Saml.Prepare`

- `callAsFunction(_:)`: `POST /_security/saml/prepare`

### `ElasticElasticsearchContracts7.Security.Service`

- `get(namespace:service:_:)`: `GET /_security/service/{namespace}/{service}`
- `replace(namespace:service:_:_:)`: `PUT /_security/service/{namespace}/{service}`
- `delete(namespace:service:_:)`: `DELETE /_security/service/{namespace}/{service}`
- `get(namespace:_:)`: `GET /_security/service/{namespace}`
- `get(_:)`: `GET /_security/service`

### `ElasticElasticsearchContracts7.Security.Service.Credential`

- `get(namespace:service:)`: `GET /_security/service/{namespace}/{service}/credential`

### `ElasticElasticsearchContracts7.Security.Service.Credential.Token`

- `clearCache(namespace:service:name:)`: `POST /_security/service/{namespace}/{service}/credential/token/{name}/_clear_cache`
- `post(namespace:service:name:_:)`: `POST /_security/service/{namespace}/{service}/credential/token/{name}`
- `replace(namespace:service:name:_:)`: `PUT /_security/service/{namespace}/{service}/credential/token/{name}`
- `delete(namespace:service:name:_:)`: `DELETE /_security/service/{namespace}/{service}/credential/token/{name}`
- `create(namespace:service:_:)`: `POST /_security/service/{namespace}/{service}/credential/token`

### `ElasticElasticsearchContracts7.Security.Settings`

- `get(_:)`: `GET /_security/settings`
- `replace(_:_:)`: `PUT /_security/settings`

### `ElasticElasticsearchContracts7.Security.Stats`

- `get()`: `GET /_security/stats`

### `ElasticElasticsearchContracts7.Security.User`

- `get(username:_:)`: `GET /_security/user/{username}`
- `post(username:_:_:)`: `POST /_security/user/{username}`
- `replace(username:_:_:)`: `PUT /_security/user/{username}`
- `delete(username:_:)`: `DELETE /_security/user/{username}`
- `get(_:)`: `GET /_security/user`

### `ElasticElasticsearchContracts7.Security.User.Disable`

- `callAsFunction(username:_:)`: `POST /_security/user/{username}/_disable`
- `put(username:_:)`: `PUT /_security/user/{username}/_disable`

### `ElasticElasticsearchContracts7.Security.User.Enable`

- `callAsFunction(username:_:)`: `POST /_security/user/{username}/_enable`
- `put(username:_:)`: `PUT /_security/user/{username}/_enable`

### `ElasticElasticsearchContracts7.Security.User.HasPrivileges`

- `get(_:)`: `GET /_security/user/_has_privileges`
- `callAsFunction(_:)`: `POST /_security/user/_has_privileges`
- `get(user:_:)`: `GET /_security/user/{user}/_has_privileges`
- `callAsFunction(user:_:)`: `POST /_security/user/{user}/_has_privileges`

### `ElasticElasticsearchContracts7.Security.User.Password`

- `callAsFunction(username:_:_:)`: `POST /_security/user/{username}/_password`
- `put(username:_:_:)`: `PUT /_security/user/{username}/_password`
- `callAsFunction(_:_:)`: `POST /_security/user/_password`
- `put(_:_:)`: `PUT /_security/user/_password`

### `ElasticElasticsearchContracts7.Security.User.Privileges`

- `get()`: `GET /_security/user/_privileges`

### `ElasticElasticsearchContracts7.Slm.ExecuteRetention`

- `callAsFunction(_:)`: `POST /_slm/_execute_retention`

### `ElasticElasticsearchContracts7.Slm.Policy`

- `get(policyId:_:)`: `GET /_slm/policy/{policyId}`
- `replace(policyId:_:_:)`: `PUT /_slm/policy/{policyId}`
- `delete(policyId:_:)`: `DELETE /_slm/policy/{policyId}`
- `get(_:)`: `GET /_slm/policy`

### `ElasticElasticsearchContracts7.Slm.Policy.Execute`

- `callAsFunction(policyId:_:)`: `PUT /_slm/policy/{policyId}/_execute`

### `ElasticElasticsearchContracts7.Slm.Start`

- `callAsFunction(_:)`: `POST /_slm/start`

### `ElasticElasticsearchContracts7.Slm.Stats`

- `get(_:)`: `GET /_slm/stats`

### `ElasticElasticsearchContracts7.Slm.Status`

- `get(_:)`: `GET /_slm/status`

### `ElasticElasticsearchContracts7.Slm.Stop`

- `callAsFunction(_:)`: `POST /_slm/stop`

### `ElasticElasticsearchContracts7.Sql`

- `get(_:_:)`: `GET /_sql`
- `callAsFunction(_:_:)`: `POST /_sql`

### `ElasticElasticsearchContracts7.Sql.Async`

- `get(id:_:)`: `GET /_sql/async/{id}`

### `ElasticElasticsearchContracts7.Sql.Async.Delete`

- `delete(id:)`: `DELETE /_sql/async/delete/{id}`

### `ElasticElasticsearchContracts7.Sql.Async.Status`

- `get(id:)`: `GET /_sql/async/status/{id}`

### `ElasticElasticsearchContracts7.Sql.Close`

- `callAsFunction(_:)`: `POST /_sql/close`

### `ElasticElasticsearchContracts7.Sql.Translate`

- `get(_:)`: `GET /_sql/translate`
- `callAsFunction(_:)`: `POST /_sql/translate`

### `ElasticElasticsearchContracts7.Ssl.Certificates`

- `list()`: `GET /_ssl/certificates`

### `ElasticElasticsearchContracts7.Streams`

- `disable(name:_:)`: `POST /_streams/{name}/_disable`
- `enable(name:_:)`: `POST /_streams/{name}/_enable`

### `ElasticElasticsearchContracts7.Streams.Status`

- `get(_:)`: `GET /_streams/status`

### `ElasticElasticsearchContracts7.Synonyms`

- `get(id:_:)`: `GET /_synonyms/{id}`
- `replace(id:_:_:)`: `PUT /_synonyms/{id}`
- `delete(id:)`: `DELETE /_synonyms/{id}`
- `get(setId:ruleId:)`: `GET /_synonyms/{setId}/{ruleId}`
- `replace(setId:ruleId:_:_:)`: `PUT /_synonyms/{setId}/{ruleId}`
- `delete(setId:ruleId:_:)`: `DELETE /_synonyms/{setId}/{ruleId}`
- `get(_:)`: `GET /_synonyms`

### `ElasticElasticsearchContracts7.Tasks`

- `cancelTaskId(taskId:_:)`: `POST /_tasks/{taskId}/_cancel`
- `get(taskId:_:)`: `GET /_tasks/{taskId}`
- `get(_:)`: `GET /_tasks`

### `ElasticElasticsearchContracts7.Tasks.Cancel`

- `callAsFunction(_:)`: `POST /_tasks/_cancel`

### `ElasticElasticsearchContracts8.TermsEnum`

- `get(index:_:)`: `GET /{index}/_terms_enum`
- `callAsFunction(index:_:)`: `POST /{index}/_terms_enum`

### `ElasticElasticsearchContracts8.Termvectors`

- `get(index:id:_:_:)`: `GET /{index}/_termvectors/{id}`
- `callAsFunction(index:id:_:_:)`: `POST /{index}/_termvectors/{id}`
- `get(index:_:_:)`: `GET /{index}/_termvectors`
- `callAsFunction(index:_:_:)`: `POST /{index}/_termvectors`

### `ElasticElasticsearchContracts8.TextStructure.FindFieldStructure`

- `get(_:)`: `GET /_text_structure/find_field_structure`

### `ElasticElasticsearchContracts8.TextStructure.FindMessageStructure`

- `get(_:_:)`: `GET /_text_structure/find_message_structure`
- `callAsFunction(_:_:)`: `POST /_text_structure/find_message_structure`

### `ElasticElasticsearchContracts8.TextStructure.FindStructure`

- `callAsFunction(_:_:)`: `POST /_text_structure/find_structure`

### `ElasticElasticsearchContracts8.TextStructure.TestGrokPattern`

- `get(_:_:)`: `GET /_text_structure/test_grok_pattern`
- `callAsFunction(_:_:)`: `POST /_text_structure/test_grok_pattern`

### `ElasticElasticsearchContracts8.Transform`

- `get(transformId:_:)`: `GET /_transform/{transformId}`
- `replace(transformId:_:_:)`: `PUT /_transform/{transformId}`
- `delete(transformId:_:)`: `DELETE /_transform/{transformId}`
- `get(_:)`: `GET /_transform`
- `reset(transformId:_:)`: `POST /_transform/{transformId}/_reset`
- `scheduleNow(transformId:_:)`: `POST /_transform/{transformId}/_schedule_now`
- `start(transformId:_:)`: `POST /_transform/{transformId}/_start`
- `stop(transformId:_:)`: `POST /_transform/{transformId}/_stop`
- `update(transformId:_:_:)`: `POST /_transform/{transformId}/_update`

### `ElasticElasticsearchContracts8.Transform.NodeStats`

- `get()`: `GET /_transform/_node_stats`

### `ElasticElasticsearchContracts8.Transform.Preview`

- `get(transformId:_:_:)`: `GET /_transform/{transformId}/_preview`
- `callAsFunction(transformId:_:_:)`: `POST /_transform/{transformId}/_preview`
- `get(_:_:)`: `GET /_transform/_preview`
- `callAsFunction(_:_:)`: `POST /_transform/_preview`

### `ElasticElasticsearchContracts8.Transform.SetUpgradeMode`

- `callAsFunction(_:)`: `POST /_transform/set_upgrade_mode`

### `ElasticElasticsearchContracts8.Transform.Stats`

- `get(transformId:_:)`: `GET /_transform/{transformId}/_stats`

### `ElasticElasticsearchContracts8.Transform.Upgrade`

- `callAsFunction(_:)`: `POST /_transform/_upgrade`

### `ElasticElasticsearchContracts8.Update`

- `update(index:id:_:_:)`: `POST /{index}/_update/{id}`

### `ElasticElasticsearchContracts8.UpdateByQuery`

- `rethrottle(taskId:_:)`: `POST /_update_by_query/{taskId}/_rethrottle`

### `ElasticElasticsearchContracts8.Watcher.Query.Watches`

- `get(_:)`: `GET /_watcher/_query/watches`
- `create(_:)`: `POST /_watcher/_query/watches`

### `ElasticElasticsearchContracts8.Watcher.Settings`

- `get(_:)`: `GET /_watcher/settings`
- `replace(_:_:)`: `PUT /_watcher/settings`

### `ElasticElasticsearchContracts8.Watcher.Start`

- `callAsFunction(_:)`: `POST /_watcher/_start`

### `ElasticElasticsearchContracts8.Watcher.Stats`

- `get(_:)`: `GET /_watcher/stats`
- `get(metric:_:)`: `GET /_watcher/stats/{metric}`

### `ElasticElasticsearchContracts8.Watcher.Stop`

- `callAsFunction(_:)`: `POST /_watcher/_stop`

### `ElasticElasticsearchContracts8.Watcher.Watch`

- `get(id:)`: `GET /_watcher/watch/{id}`
- `post(id:_:_:)`: `POST /_watcher/watch/{id}`
- `replace(id:_:_:)`: `PUT /_watcher/watch/{id}`
- `delete(id:)`: `DELETE /_watcher/watch/{id}`

### `ElasticElasticsearchContracts8.Watcher.Watch.Ack`

- `callAsFunction(watchId:)`: `POST /_watcher/watch/{watchId}/_ack`
- `put(watchId:)`: `PUT /_watcher/watch/{watchId}/_ack`
- `callAsFunction(watchId:actionId:)`: `POST /_watcher/watch/{watchId}/_ack/{actionId}`
- `put(watchId:actionId:)`: `PUT /_watcher/watch/{watchId}/_ack/{actionId}`

### `ElasticElasticsearchContracts8.Watcher.Watch.Activate`

- `callAsFunction(watchId:)`: `POST /_watcher/watch/{watchId}/_activate`
- `put(watchId:)`: `PUT /_watcher/watch/{watchId}/_activate`

### `ElasticElasticsearchContracts8.Watcher.Watch.Deactivate`

- `callAsFunction(watchId:)`: `POST /_watcher/watch/{watchId}/_deactivate`
- `put(watchId:)`: `PUT /_watcher/watch/{watchId}/_deactivate`

### `ElasticElasticsearchContracts8.Watcher.Watch.Execute`

- `callAsFunction(id:_:_:)`: `POST /_watcher/watch/{id}/_execute`
- `put(id:_:_:)`: `PUT /_watcher/watch/{id}/_execute`
- `callAsFunction(_:_:)`: `POST /_watcher/watch/_execute`
- `put(_:_:)`: `PUT /_watcher/watch/_execute`

### `ElasticElasticsearchContracts8.Xpack`

- `get(_:)`: `GET /_xpack`

### `ElasticElasticsearchContracts8.Xpack.Usage`

- `get(_:)`: `GET /_xpack/usage`

## Laws

- `Elastic.Elasticsearch.API.Laws.reads(_:)`

## Left out

- Which aggregation a reply holds. Elastic's description names none, so `AggregationsAggregate` is read as the first type that fits: an average reads as another aggregation with one value. The numbers are kept; take the type from the request that was sent.

## Notice

`Tests/Fixtures/elasticsearch-openapi.json` is Elastic's own description, 881 operations, copied unchanged from [elastic/elasticsearch-specification](https://github.com/elastic/elasticsearch-specification/blob/667599f291f22a57ec9920a1fa1a5e014bda4ab7/output/openapi/elasticsearch-openapi.json). It keeps its own licence, the Apache License 2.0 in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of Elastic, which neither makes nor endorses it.

The description leaves out what Elastic's own model beside it states: the field that a query or a sort names, the short form of a query, the aggregations within a bucket, and which numbers are whole. The generated code follows the model there, by the corrections in `Tests/Fixtures/profile.json`; `Tests/Fixtures/NOTICE.md` lists them with their sources. `swift run --traits Generator "Elastic Elasticsearch Generator" generate --description Tests/Fixtures/elasticsearch-openapi.json` writes the code again, and `coverage` in the place of `generate` lists what is missing.
