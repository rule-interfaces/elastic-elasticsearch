public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Cat.Indices {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Cat.Indices {
    public func callAsFunction(_ index: String) -> Elastic.Elasticsearch.Path.Cat.Indices.Item { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Cat.Indices.Item {
    public func list(
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        health: ElasticElasticsearchContracts1.Cat.Indices.Request.ListIndexQuery.Health? = nil,
        includeUnloadedSegments: Bool? = nil,
        pri: Bool? = nil,
        masterTimeout: String? = nil,
        h: Elastic.Elasticsearch.CatTypesCatIndicesColumnsForm? = nil,
        s: Elastic.Elasticsearch.NamesForm? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.Indices.Request.ListIndexQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Indices.Request.ListIndexQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatIndicesIndicesRecord] {
        try await self.contract.cat.indices.list(
            index: self.index,
            ElasticElasticsearchContracts1.Cat.Indices.Request.ListIndexQuery(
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
