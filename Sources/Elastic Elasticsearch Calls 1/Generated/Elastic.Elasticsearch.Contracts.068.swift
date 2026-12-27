public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Cluster {
    public struct Settings: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cluster {
    public var settings: Elastic.Elasticsearch.Path.Cluster.Settings { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Cluster.Settings {
    public func get(
        flatSettings: Bool? = nil,
        includeDefaults: Bool? = nil,
        masterTimeout: String? = nil,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Cluster.Settings.Reply.Get {
        try await self.contract.cluster.settings.get(
            ElasticElasticsearchContracts1.Cluster.Settings.Request.GetQuery(flatSettings: flatSettings, includeDefaults: includeDefaults, masterTimeout: masterTimeout, timeout: timeout)
        )
    }

    public func replace(
        _ query: ElasticElasticsearchContracts1.Cluster.Settings.Request.ReplaceQuery,
        _ request: ElasticElasticsearchContracts1.Cluster.Settings.Request.Replace
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Cluster.Settings.Reply.Replace {
        try await self.contract.cluster.settings.replace(query, request)
    }
}
