public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Item.Aliases {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Aliases {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.Item.Aliases.Item { .init(contract: contract, index: index, name: name) }
}

extension Elastic.Elasticsearch.Path.Item.Aliases.Item {
    public func post(
        _ query: ElasticElasticsearchContracts3.Aliases.Request.PostQuery,
        _ request: ElasticElasticsearchContracts3.Aliases.Request.Post
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesAliasesResponseBody {
        try await self.contract.aliases.post(index: self.index, name: self.name, query, request)
    }

    public func replace(
        _ query: ElasticElasticsearchContracts3.Aliases.Request.ReplaceQuery,
        _ request: ElasticElasticsearchContracts3.Aliases.Request.Replace
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesAliasesResponseBody {
        try await self.contract.aliases.replace(index: self.index, name: self.name, query, request)
    }

    public func delete(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesAliasesResponseBody {
        try await self.contract.aliases.delete(index: self.index, name: self.name, ElasticElasticsearchContracts3.Aliases.Request.DeleteQuery(masterTimeout: masterTimeout, timeout: timeout))
    }
}
