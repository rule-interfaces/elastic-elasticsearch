public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path {
    public struct Aliases: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var aliases: Elastic.Elasticsearch.Path.Aliases { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Aliases {
    public func create(
        _ query: ElasticElasticsearchContracts3.Aliases.Request.CreateQuery,
        _ request: ElasticElasticsearchContracts3.Aliases.Request.Create
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesUpdateAliasesIndicesUpdateAliasesResponseBody {
        try await self.contract.aliases.create(query, request)
    }
}
