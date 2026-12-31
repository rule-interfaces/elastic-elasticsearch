import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Nodes {
    public struct ItemStep: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let metric: String
    }
}

extension Elastic.Elasticsearch.Path.Nodes {
    public func callAsFunction(_ metric: String) -> Elastic.Elasticsearch.Path.Nodes.ItemStep { .init(contract: contract, metric: metric) }
}

extension Elastic.Elasticsearch.Path.Nodes.ItemStep {
    public func get(flatSettings: Bool? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesInfoResponseBase {
        try await self.contract.nodes.get(metric: self.metric, ElasticElasticsearchContracts6.Nodes.Request.GetMetricQuery(flatSettings: flatSettings, timeout: timeout))
    }
}
