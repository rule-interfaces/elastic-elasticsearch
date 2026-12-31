import Elastic_Elasticsearch_Contracts_6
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
        timeout: String? = nil,
        secureSettingsPassword: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesReloadSecureSettingsResponseBase {
        try await self.contract.nodes.reloadSecureSettings(
            ElasticElasticsearchContracts6.Nodes.ReloadSecureSettings.RequestValues.CallAsFunctionQuery(timeout: timeout),
            ElasticElasticsearchContracts6.Nodes.ReloadSecureSettings.RequestValues.CallAsFunction(secureSettingsPassword: secureSettingsPassword)
        )
    }
}
