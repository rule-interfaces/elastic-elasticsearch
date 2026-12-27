public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Item {
    public struct ShardStores: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var shardStores: Elastic.Elasticsearch.Path.Item.ShardStores { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.ShardStores {
    public func get(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        status: ElasticElasticsearchContracts3.ShardStores.Request.GetIndexQuery.Status? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.ShardStores.Reply.GetIndex {
        try await self.contract.shardStores.get(
            index: self.index,
            ElasticElasticsearchContracts3.ShardStores.Request.GetIndexQuery(allowNoIndices: allowNoIndices, expandWildcards: expandWildcards, ignoreUnavailable: ignoreUnavailable, status: status)
        )
    }
}
