public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch.Path.SearchableSnapshots.Cache {
    public struct Clear: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.SearchableSnapshots.Cache {
    public var clear: Elastic.Elasticsearch.Path.SearchableSnapshots.Cache.Clear { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.SearchableSnapshots.Cache.Clear {
    public func callAsFunction(
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        allowNoIndices: Bool? = nil,
        ignoreUnavailable: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> JSON {
        try await self.contract.searchableSnapshots.cache.clear(
            ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Clear.RequestValues.CallAsFunctionQuery(
                expandWildcards: expandWildcards,
                allowNoIndices: allowNoIndices,
                ignoreUnavailable: ignoreUnavailable
            )
        )
    }
}
