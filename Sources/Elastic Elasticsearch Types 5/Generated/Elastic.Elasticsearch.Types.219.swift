public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslSpanQuery: Hashable, Sendable, JSON.Coded {
        public var spanContaining: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslSpanContainingQuery>?
        public var spanFieldMasking: Elastic.Elasticsearch.QueryDslSpanFieldMaskingQuery?
        public var spanFirst: Elastic.Elasticsearch.QueryDslSpanFirstQuery?
        public var spanGap: [String: Int64]?
        public var spanMulti: Elastic.Elasticsearch.QueryDslSpanMultiTermQuery?
        public var spanNear: Elastic.Elasticsearch.QueryDslSpanNearQuery?
        public var spanNot: Elastic.Elasticsearch.QueryDslSpanNotQuery?
        public var spanOr: Elastic.Elasticsearch.QueryDslSpanOrQuery?
        public var spanTerm: [String: Elastic.Elasticsearch.QueryDslSpanTermQuery]?
        public var spanWithin: Elastic.Elasticsearch.QueryDslSpanWithinQuery?

        public init(
            spanContaining: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslSpanContainingQuery>? = nil,
            spanFieldMasking: Elastic.Elasticsearch.QueryDslSpanFieldMaskingQuery? = nil,
            spanFirst: Elastic.Elasticsearch.QueryDslSpanFirstQuery? = nil,
            spanGap: [String: Int64]? = nil,
            spanMulti: Elastic.Elasticsearch.QueryDslSpanMultiTermQuery? = nil,
            spanNear: Elastic.Elasticsearch.QueryDslSpanNearQuery? = nil,
            spanNot: Elastic.Elasticsearch.QueryDslSpanNotQuery? = nil,
            spanOr: Elastic.Elasticsearch.QueryDslSpanOrQuery? = nil,
            spanTerm: [String: Elastic.Elasticsearch.QueryDslSpanTermQuery]? = nil,
            spanWithin: Elastic.Elasticsearch.QueryDslSpanWithinQuery? = nil
        ) {
            self.spanContaining = spanContaining
            self.spanFieldMasking = spanFieldMasking
            self.spanFirst = spanFirst
            self.spanGap = spanGap
            self.spanMulti = spanMulti
            self.spanNear = spanNear
            self.spanNot = spanNot
            self.spanOr = spanOr
            self.spanTerm = spanTerm
            self.spanWithin = spanWithin
        }
    }
}
