import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path {
    public struct Flush: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var flush: Elastic.Elasticsearch.Path.Flush { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Flush {
    public func get(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        force: Bool? = nil,
        ignoreUnavailable: Bool? = nil,
        waitIfOngoing: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.ShardsOperationResponseBase {
        try await self.contract.flush.get(
            ElasticElasticsearchContracts3.Flush.RequestValues.GetQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                force: force,
                ignoreUnavailable: ignoreUnavailable,
                waitIfOngoing: waitIfOngoing
            )
        )
    }

    public func callAsFunction(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        force: Bool? = nil,
        ignoreUnavailable: Bool? = nil,
        waitIfOngoing: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.ShardsOperationResponseBase {
        try await self.contract.flush(
            ElasticElasticsearchContracts3.Flush.RequestValues.CallAsFunctionQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                force: force,
                ignoreUnavailable: ignoreUnavailable,
                waitIfOngoing: waitIfOngoing
            )
        )
    }
}
