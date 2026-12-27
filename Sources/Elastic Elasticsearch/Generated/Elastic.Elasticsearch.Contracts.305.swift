public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Item {
    public struct ReloadSearchAnalyzers: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var reloadSearchAnalyzers: Elastic.Elasticsearch.Path.Item.ReloadSearchAnalyzers { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.ReloadSearchAnalyzers {
    public func get(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        resource: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesReloadSearchAnalyzersReloadResult {
        try await self.contract.reloadSearchAnalyzers.get(
            index: self.index,
            ElasticElasticsearchContracts3.ReloadSearchAnalyzers.RequestValues.GetQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreUnavailable: ignoreUnavailable,
                resource: resource
            )
        )
    }

    public func callAsFunction(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        resource: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesReloadSearchAnalyzersReloadResult {
        try await self.contract.reloadSearchAnalyzers(
            index: self.index,
            ElasticElasticsearchContracts3.ReloadSearchAnalyzers.RequestValues.CallAsFunctionQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreUnavailable: ignoreUnavailable,
                resource: resource
            )
        )
    }
}
