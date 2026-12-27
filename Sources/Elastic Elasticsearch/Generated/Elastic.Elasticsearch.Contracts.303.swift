public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Item {
    public struct Recovery: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var recovery: Elastic.Elasticsearch.Path.Item.Recovery { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Recovery {
    public func get(
        activeOnly: Bool? = nil,
        detailed: Bool? = nil,
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesRecoveryRecoveryStatus] {
        try await self.contract.recovery.get(
            index: self.index,
            ElasticElasticsearchContracts3.Recovery.Request.GetIndexQuery(
                activeOnly: activeOnly,
                detailed: detailed,
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreUnavailable: ignoreUnavailable
            )
        )
    }
}
