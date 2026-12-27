public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Nodes {
    public struct ReloadSecureSettings: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Nodes {
    public var reloadSecureSettings: Elastic.Elasticsearch.Path.Nodes.ReloadSecureSettings { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Nodes.ReloadSecureSettings {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts6.Nodes.ReloadSecureSettings.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts6.Nodes.ReloadSecureSettings.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesReloadSecureSettingsResponseBase {
        try await self.contract.nodes.reloadSecureSettings(query, request)
    }
}
