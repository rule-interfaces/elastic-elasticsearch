import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path {
    public struct Recovery: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var recovery: Elastic.Elasticsearch.Path.Recovery { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Recovery {
    public func get(
        activeOnly: Bool? = nil,
        detailed: Bool? = nil,
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesRecoveryRecoveryStatus] {
        try await self.contract.recovery.get(
            ElasticElasticsearchContracts3.Recovery.Request.GetQuery(
                activeOnly: activeOnly,
                detailed: detailed,
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreUnavailable: ignoreUnavailable
            )
        )
    }
}
