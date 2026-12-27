import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Nodes {
    public struct Usage: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Nodes {
    public var usage: Elastic.Elasticsearch.Path.Nodes.Usage { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Nodes.Usage {
    public func get(timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesUsageResponseBase {
        try await self.contract.nodes.usage.get(ElasticElasticsearchContracts6.Nodes.Usage.Request.GetQuery(timeout: timeout))
    }
}
