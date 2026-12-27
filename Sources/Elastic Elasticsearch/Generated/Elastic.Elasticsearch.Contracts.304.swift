public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Item {
    public struct Refresh: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var refresh: Elastic.Elasticsearch.Path.Item.Refresh { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Refresh {
    public func get(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.ShardsOperationResponseBase {
        try await self.contract.refresh.get(
            index: self.index,
            ElasticElasticsearchContracts3.Refresh.RequestValues.GetIndexQuery(allowNoIndices: allowNoIndices, expandWildcards: expandWildcards, ignoreUnavailable: ignoreUnavailable)
        )
    }

    public func callAsFunction(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.ShardsOperationResponseBase {
        try await self.contract.refresh(
            index: self.index,
            ElasticElasticsearchContracts3.Refresh.RequestValues.CallAsFunctionIndexQuery(allowNoIndices: allowNoIndices, expandWildcards: expandWildcards, ignoreUnavailable: ignoreUnavailable)
        )
    }
}
