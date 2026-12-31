public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5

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
        masterTimeout: String? = nil,
        timeout: String? = nil,
        filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
        indexRouting: String? = nil,
        isWriteIndex: Bool? = nil,
        routing: String? = nil,
        searchRouting: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesAliasesResponseBody {
        try await self.contract.aliases.post(
            index: self.index,
            name: self.name,
            ElasticElasticsearchContracts3.Aliases.Request.PostQuery(masterTimeout: masterTimeout, timeout: timeout),
            ElasticElasticsearchContracts3.Aliases.Request.Post(filter: filter, indexRouting: indexRouting, isWriteIndex: isWriteIndex, routing: routing, searchRouting: searchRouting)
        )
    }

    public func replace(
        masterTimeout: String? = nil,
        timeout: String? = nil,
        filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
        indexRouting: String? = nil,
        isWriteIndex: Bool? = nil,
        routing: String? = nil,
        searchRouting: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesAliasesResponseBody {
        try await self.contract.aliases.replace(
            index: self.index,
            name: self.name,
            ElasticElasticsearchContracts3.Aliases.Request.ReplaceQuery(masterTimeout: masterTimeout, timeout: timeout),
            ElasticElasticsearchContracts3.Aliases.Request.Replace(filter: filter, indexRouting: indexRouting, isWriteIndex: isWriteIndex, routing: routing, searchRouting: searchRouting)
        )
    }

    public func delete(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesAliasesResponseBody {
        try await self.contract.aliases.delete(index: self.index, name: self.name, ElasticElasticsearchContracts3.Aliases.Request.DeleteQuery(masterTimeout: masterTimeout, timeout: timeout))
    }
}
