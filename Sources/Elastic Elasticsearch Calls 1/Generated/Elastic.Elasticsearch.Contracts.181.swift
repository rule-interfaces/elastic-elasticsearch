import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path {
    public struct Refresh: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var refresh: Elastic.Elasticsearch.Path.Refresh { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Refresh {
    public func get(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.ShardsOperationResponseBase {
        try await self.contract.refresh.get(
            ElasticElasticsearchContracts3.Refresh.RequestValues.GetQuery(allowNoIndices: allowNoIndices, expandWildcards: expandWildcards, ignoreUnavailable: ignoreUnavailable)
        )
    }

    public func callAsFunction(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.ShardsOperationResponseBase {
        try await self.contract.refresh(
            ElasticElasticsearchContracts3.Refresh.RequestValues.CallAsFunctionQuery(allowNoIndices: allowNoIndices, expandWildcards: expandWildcards, ignoreUnavailable: ignoreUnavailable)
        )
    }
}
