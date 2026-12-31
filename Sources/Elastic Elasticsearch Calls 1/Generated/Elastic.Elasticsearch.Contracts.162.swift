import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_6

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
        masterTimeout: String? = nil,
        timeout: String? = nil,
        actions: [Elastic.Elasticsearch.IndicesUpdateAliasesAction]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesUpdateAliasesIndicesUpdateAliasesResponseBody {
        try await self.contract.aliases.create(
            ElasticElasticsearchContracts3.Aliases.Request.CreateQuery(masterTimeout: masterTimeout, timeout: timeout),
            ElasticElasticsearchContracts3.Aliases.Request.Create(actions: actions)
        )
    }
}
