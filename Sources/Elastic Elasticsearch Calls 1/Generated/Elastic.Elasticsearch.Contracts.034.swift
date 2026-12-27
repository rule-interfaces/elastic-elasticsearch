public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Cat {
    public struct Nodes: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cat {
    public var nodes: Elastic.Elasticsearch.Path.Cat.Nodes { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Cat.Nodes {
    public func list(
        fullId: Bool? = nil,
        includeUnloadedSegments: Bool? = nil,
        h: Elastic.Elasticsearch.CatTypesCatNodeColumnsForm? = nil,
        s: Elastic.Elasticsearch.NamesForm? = nil,
        masterTimeout: String? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.Nodes.Request.ListQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Nodes.Request.ListQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatNodesNodesRecord] {
        try await self.contract.cat.nodes.list(
            ElasticElasticsearchContracts1.Cat.Nodes.Request.ListQuery(
                fullId: fullId,
                includeUnloadedSegments: includeUnloadedSegments,
                h: h,
                s: s,
                masterTimeout: masterTimeout,
                format: format,
                help: help,
                v: v,
                bytes: bytes,
                time: time
            )
        )
    }
}
