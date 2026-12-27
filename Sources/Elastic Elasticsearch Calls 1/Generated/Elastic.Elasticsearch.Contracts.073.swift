import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch.Path.Cluster {
    public struct State: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cluster {
    public var state: Elastic.Elasticsearch.Path.Cluster.State { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Cluster.State {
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
            ElasticElasticsearchContracts1.Cluster.State.Request.GetQuery(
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
