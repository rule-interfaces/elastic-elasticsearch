import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Nodes.Usage {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let metric: String
    }
}

extension Elastic.Elasticsearch.Path.Nodes.Usage {
    public func callAsFunction(_ metric: String) -> Elastic.Elasticsearch.Path.Nodes.Usage.Item { .init(contract: contract, metric: metric) }
}

extension Elastic.Elasticsearch.Path.Nodes.Usage.Item {
    public func get(timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesUsageResponseBase {
        try await self.contract.nodes.usage.get(metric: self.metric, ElasticElasticsearchContracts6.Nodes.Usage.Request.GetMetricQuery(timeout: timeout))
    }
}
