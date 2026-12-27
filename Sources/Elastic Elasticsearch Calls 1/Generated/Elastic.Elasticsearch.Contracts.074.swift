import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch.Path.Cluster.State {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let metric: String
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Cluster.State {
    public func callAsFunction(_ metric: String, _ index: String) -> Elastic.Elasticsearch.Path.Cluster.State.Item { .init(contract: contract, metric: metric, index: index) }
}

extension Elastic.Elasticsearch.Path.Cluster.State.Item {
    public func get(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        flatSettings: Bool? = nil,
        ignoreUnavailable: Bool? = nil,
        local: Bool? = nil,
        masterTimeout: String? = nil,
        waitForMetadataVersion: Int64? = nil,
        waitForTimeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> JSON {
        try await self.contract.cluster.state.get(
            metric: self.metric,
            index: self.index,
            ElasticElasticsearchContracts1.Cluster.State.Request.GetMetricIndexQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                flatSettings: flatSettings,
                ignoreUnavailable: ignoreUnavailable,
                local: local,
                masterTimeout: masterTimeout,
                waitForMetadataVersion: waitForMetadataVersion,
                waitForTimeout: waitForTimeout
            )
        )
    }
}
