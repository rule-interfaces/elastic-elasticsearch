public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Cat {
    public struct Node: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let nodeId: String
    }
}

extension Elastic.Elasticsearch.Path.Cat {
    public func node(_ nodeId: String) -> Elastic.Elasticsearch.Path.Cat.Node { .init(contract: contract, nodeId: nodeId) }
}

extension Elastic.Elasticsearch.Path.Cat.Node {
    public func list(
        h: Elastic.Elasticsearch.CatTypesCatAllocationColumnsForm? = nil,
        s: Elastic.Elasticsearch.NamesForm? = nil,
        local: Bool? = nil,
        masterTimeout: String? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.Allocation.Request.ListNodeIdQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Allocation.Request.ListNodeIdQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatAllocationAllocationRecord] {
        try await self.contract.cat.allocation.list(
            nodeId: self.nodeId,
            ElasticElasticsearchContracts1.Cat.Allocation.Request.ListNodeIdQuery(h: h, s: s, local: local, masterTimeout: masterTimeout, format: format, help: help, v: v, bytes: bytes, time: time)
        )
    }
}
