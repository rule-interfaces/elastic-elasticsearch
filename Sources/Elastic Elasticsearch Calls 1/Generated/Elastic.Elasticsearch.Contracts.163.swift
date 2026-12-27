public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct IndexTemplate: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var indexTemplate: Elastic.Elasticsearch.Path.IndexTemplate { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.IndexTemplate {
    public func get(
        local: Bool? = nil,
        flatSettings: Bool? = nil,
        masterTimeout: String? = nil,
        includeDefaults: Bool? = nil,
        includeManagedFields: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.IndexTemplate.Reply.GetQuery {
        try await self.contract.indexTemplate.get(
            ElasticElasticsearchContracts3.IndexTemplate.Request.GetQuery(
                local: local,
                flatSettings: flatSettings,
                masterTimeout: masterTimeout,
                includeDefaults: includeDefaults,
                includeManagedFields: includeManagedFields
            )
        )
    }
}
