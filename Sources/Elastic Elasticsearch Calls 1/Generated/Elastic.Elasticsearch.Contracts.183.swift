import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path.Resolve {
    public struct Cluster: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Resolve {
    public var cluster: Elastic.Elasticsearch.Path.Resolve.Cluster { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Resolve.Cluster {
    public func get(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreThrottled: Bool? = nil,
        ignoreUnavailable: Bool? = nil,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesResolveClusterResolveClusterInfo] {
        try await self.contract.resolve.cluster.get(
            ElasticElasticsearchContracts3.Resolve.Cluster.Request.GetQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreThrottled: ignoreThrottled,
                ignoreUnavailable: ignoreUnavailable,
                timeout: timeout
            )
        )
    }
}
