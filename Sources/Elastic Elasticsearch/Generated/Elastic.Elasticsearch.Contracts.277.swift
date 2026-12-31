public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Item.Alias {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Alias {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.Item.Alias.Item { .init(contract: contract, index: index, name: name) }
}

extension Elastic.Elasticsearch.Path.Item.Alias.Item {
    public func get(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        masterTimeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesGetAliasIndexAliases] {
        try await self.contract.alias.get(
            index: self.index,
            name: self.name,
            ElasticElasticsearchContracts3.Alias.Request.GetIndexNameQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreUnavailable: ignoreUnavailable,
                masterTimeout: masterTimeout
            )
        )
    }

    public func post(
        masterTimeout: String? = nil,
        timeout: String? = nil,
        filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
        indexRouting: String? = nil,
        isWriteIndex: Bool? = nil,
        routing: String? = nil,
        searchRouting: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesAliasesResponseBody {
        try await self.contract.alias.post(
            index: self.index,
            name: self.name,
            ElasticElasticsearchContracts3.Alias.Request.PostQuery(masterTimeout: masterTimeout, timeout: timeout),
            ElasticElasticsearchContracts3.Alias.Request.Post(filter: filter, indexRouting: indexRouting, isWriteIndex: isWriteIndex, routing: routing, searchRouting: searchRouting)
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
        try await self.contract.alias.replace(
            index: self.index,
            name: self.name,
            ElasticElasticsearchContracts3.Alias.Request.ReplaceQuery(masterTimeout: masterTimeout, timeout: timeout),
            ElasticElasticsearchContracts3.Alias.Request.Replace(filter: filter, indexRouting: indexRouting, isWriteIndex: isWriteIndex, routing: routing, searchRouting: searchRouting)
        )
    }

    public func delete(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesAliasesResponseBody {
        try await self.contract.alias.delete(index: self.index, name: self.name, ElasticElasticsearchContracts3.Alias.Request.DeleteQuery(masterTimeout: masterTimeout, timeout: timeout))
    }

    public func head(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        masterTimeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) {
        try await self.contract.alias.head(
            index: self.index,
            name: self.name,
            ElasticElasticsearchContracts3.Alias.Request.HeadIndexQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreUnavailable: ignoreUnavailable,
                masterTimeout: masterTimeout
            )
        )
    }
}
