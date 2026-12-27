public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Item {
    public struct Flush: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var flush: Elastic.Elasticsearch.Path.Item.Flush { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Flush {
    public func get(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        force: Bool? = nil,
        ignoreUnavailable: Bool? = nil,
        waitIfOngoing: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.ShardsOperationResponseBase {
        try await self.contract.flush.get(
            index: self.index,
            ElasticElasticsearchContracts3.Flush.RequestValues.GetIndexQuery(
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
            index: self.index,
            ElasticElasticsearchContracts3.Flush.RequestValues.CallAsFunctionIndexQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                force: force,
                ignoreUnavailable: ignoreUnavailable,
                waitIfOngoing: waitIfOngoing
            )
        )
    }
}
