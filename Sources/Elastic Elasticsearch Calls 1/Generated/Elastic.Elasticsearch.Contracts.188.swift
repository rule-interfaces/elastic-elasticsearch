public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path {
    public struct ShardStores: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var shardStores: Elastic.Elasticsearch.Path.ShardStores { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.ShardStores {
    public func get(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        status: ElasticElasticsearchContracts3.ShardStores.Request.GetQuery.Status? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.ShardStores.Reply.GetQuery {
        try await self.contract.shardStores.get(
            ElasticElasticsearchContracts3.ShardStores.Request.GetQuery(allowNoIndices: allowNoIndices, expandWildcards: expandWildcards, ignoreUnavailable: ignoreUnavailable, status: status)
        )
    }
}
