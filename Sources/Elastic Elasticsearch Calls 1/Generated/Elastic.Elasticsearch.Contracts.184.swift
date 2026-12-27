import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path.Resolve.Cluster {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.Resolve.Cluster {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.Resolve.Cluster.Item { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.Resolve.Cluster.Item {
    public func get(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreThrottled: Bool? = nil,
        ignoreUnavailable: Bool? = nil,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesResolveClusterResolveClusterInfo] {
        try await self.contract.resolve.cluster.get(
            name: self.name,
            ElasticElasticsearchContracts3.Resolve.Cluster.Request.GetNameQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreThrottled: ignoreThrottled,
                ignoreUnavailable: ignoreUnavailable,
                timeout: timeout
            )
        )
    }
}
