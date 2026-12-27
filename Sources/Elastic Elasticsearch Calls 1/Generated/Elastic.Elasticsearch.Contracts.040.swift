public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Cat {
    public struct Segments: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cat {
    public var segments: Elastic.Elasticsearch.Path.Cat.Segments { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Cat.Segments {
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
        bytes: ElasticElasticsearchContracts1.Cat.Segments.Request.ListQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Segments.Request.ListQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatSegmentsSegmentsRecord] {
        try await self.contract.cat.segments.list(
            ElasticElasticsearchContracts1.Cat.Segments.Request.ListQuery(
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
