import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path {
    public struct Nodes: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var nodes: Elastic.Elasticsearch.Path.Nodes { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Nodes {
    public func get(flatSettings: Bool? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesInfoResponseBase {
        try await self.contract.nodes.get(ElasticElasticsearchContracts6.Nodes.Request.GetQuery(flatSettings: flatSettings, timeout: timeout))
    }
}
