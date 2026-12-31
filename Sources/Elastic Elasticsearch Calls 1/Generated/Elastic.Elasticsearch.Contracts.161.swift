import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Alias {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.Alias {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.Alias.Item { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.Alias.Item {
    public func get(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        masterTimeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesGetAliasIndexAliases] {
        try await self.contract.alias.get(
            name: self.name,
            ElasticElasticsearchContracts3.Alias.Request.GetNameQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreUnavailable: ignoreUnavailable,
                masterTimeout: masterTimeout
            )
        )
    }

    public func head(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        masterTimeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) {
        try await self.contract.alias.head(
            name: self.name,
            ElasticElasticsearchContracts3.Alias.Request.HeadNameQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreUnavailable: ignoreUnavailable,
                masterTimeout: masterTimeout
            )
        )
    }
}
