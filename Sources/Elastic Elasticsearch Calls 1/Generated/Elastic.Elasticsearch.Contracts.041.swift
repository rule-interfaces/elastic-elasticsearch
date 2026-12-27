public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Cat.Segments {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Cat.Segments {
    public func callAsFunction(_ index: String) -> Elastic.Elasticsearch.Path.Cat.Segments.Item { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Cat.Segments.Item {
    public func list(
        h: Elastic.Elasticsearch.CatTypesCatSegmentsColumnsForm? = nil,
        s: Elastic.Elasticsearch.NamesForm? = nil,
        local: Bool? = nil,
        masterTimeout: String? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        allowNoIndices: Bool? = nil,
        ignoreThrottled: Bool? = nil,
        ignoreUnavailable: Bool? = nil,
        allowClosed: Bool? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.Segments.Request.ListIndexQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Segments.Request.ListIndexQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatSegmentsSegmentsRecord] {
        try await self.contract.cat.segments.list(
            index: self.index,
            ElasticElasticsearchContracts1.Cat.Segments.Request.ListIndexQuery(
                h: h,
                s: s,
                local: local,
                masterTimeout: masterTimeout,
                expandWildcards: expandWildcards,
                allowNoIndices: allowNoIndices,
                ignoreThrottled: ignoreThrottled,
                ignoreUnavailable: ignoreUnavailable,
                allowClosed: allowClosed,
                format: format,
                help: help,
                v: v,
                bytes: bytes,
                time: time
            )
        )
    }
}
