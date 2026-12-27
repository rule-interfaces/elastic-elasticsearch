public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch.Path.Item.SearchableSnapshots.Cache {
    public struct Clear: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item.SearchableSnapshots.Cache {
    public var clear: Elastic.Elasticsearch.Path.Item.SearchableSnapshots.Cache.Clear { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.SearchableSnapshots.Cache.Clear {
    public func callAsFunction(
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        allowNoIndices: Bool? = nil,
        ignoreUnavailable: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> JSON {
        try await self.contract.searchableSnapshots.cache.clear(
            index: self.index,
            ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Clear.RequestValues.CallAsFunctionIndexQuery(
                expandWildcards: expandWildcards,
                allowNoIndices: allowNoIndices,
                ignoreUnavailable: ignoreUnavailable
            )
        )
    }
}
