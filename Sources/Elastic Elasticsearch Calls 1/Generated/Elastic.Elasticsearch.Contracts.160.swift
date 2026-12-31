import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path {
    public struct Alias: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var alias: Elastic.Elasticsearch.Path.Alias { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Alias {
    public func get(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        masterTimeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesGetAliasIndexAliases] {
        try await self.contract.alias.get(
            ElasticElasticsearchContracts3.Alias.Request.GetQuery(allowNoIndices: allowNoIndices, expandWildcards: expandWildcards, ignoreUnavailable: ignoreUnavailable, masterTimeout: masterTimeout)
        )
    }
}
