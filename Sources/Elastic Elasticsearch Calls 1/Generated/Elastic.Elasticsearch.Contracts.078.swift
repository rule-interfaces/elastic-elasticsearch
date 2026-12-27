import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch.Path.Cluster {
    public struct Metric: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let metric: String
    }
}

extension Elastic.Elasticsearch.Path.Cluster {
    public func metric(_ metric: String) -> Elastic.Elasticsearch.Path.Cluster.Metric { .init(contract: contract, metric: metric) }
}

extension Elastic.Elasticsearch.Path.Cluster.Metric {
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
            ElasticElasticsearchContracts1.Cluster.State.Request.GetMetricQuery(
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
