public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8

extension Elastic.Elasticsearch.Path.Watcher {
    public struct Settings: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Watcher {
    public var settings: Elastic.Elasticsearch.Path.Watcher.Settings { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Watcher.Settings {
    public func get(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Settings.Reply.Get {
        try await self.contract.watcher.settings.get(ElasticElasticsearchContracts8.Watcher.Settings.Request.GetQuery(masterTimeout: masterTimeout))
    }

    public func replace(
        masterTimeout: String? = nil,
        timeout: String? = nil,
        indexAutoExpandReplicas: String? = nil,
        indexNumberOfReplicas: Int64? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Settings.Reply.Replace {
        try await self.contract.watcher.settings.replace(
            ElasticElasticsearchContracts8.Watcher.Settings.Request.ReplaceQuery(masterTimeout: masterTimeout, timeout: timeout),
            ElasticElasticsearchContracts8.Watcher.Settings.Request.Replace(indexAutoExpandReplicas: indexAutoExpandReplicas, indexNumberOfReplicas: indexNumberOfReplicas)
        )
    }
}
