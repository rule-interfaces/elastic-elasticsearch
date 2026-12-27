public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Cat {
    public struct Indices: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cat {
    public var indices: Elastic.Elasticsearch.Path.Cat.Indices { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Cat.Indices {
    public func list(
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        health: ElasticElasticsearchContracts1.Cat.Indices.Request.ListQuery.Health? = nil,
        includeUnloadedSegments: Bool? = nil,
        pri: Bool? = nil,
        masterTimeout: String? = nil,
        h: Elastic.Elasticsearch.CatTypesCatIndicesColumnsForm? = nil,
        s: Elastic.Elasticsearch.NamesForm? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.Indices.Request.ListQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Indices.Request.ListQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatIndicesIndicesRecord] {
        try await self.contract.cat.indices.list(
            ElasticElasticsearchContracts1.Cat.Indices.Request.ListQuery(
                expandWildcards: expandWildcards,
                health: health,
                includeUnloadedSegments: includeUnloadedSegments,
                pri: pri,
                masterTimeout: masterTimeout,
                h: h,
                s: s,
                format: format,
                help: help,
                v: v,
                bytes: bytes,
                time: time
            )
        )
    }
}
