public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct ComponentTemplate: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var componentTemplate: Elastic.Elasticsearch.Path.ComponentTemplate { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.ComponentTemplate {
    public func get(
        flatSettings: Bool? = nil,
        settingsFilter: ElasticElasticsearchContracts1.ComponentTemplate.Request.GetQuery.SettingsFilter? = nil,
        includeDefaults: Bool? = nil,
        local: Bool? = nil,
        masterTimeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.ComponentTemplate.Reply.GetQuery {
        try await self.contract.componentTemplate.get(
            ElasticElasticsearchContracts1.ComponentTemplate.Request.GetQuery(
                flatSettings: flatSettings,
                settingsFilter: settingsFilter,
                includeDefaults: includeDefaults,
                local: local,
                masterTimeout: masterTimeout
            )
        )
    }
}
