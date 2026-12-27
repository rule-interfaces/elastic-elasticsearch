public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityQueryApiKeysApiKeyQueryContainer: Hashable, Sendable, JSON.Coded {
        public var bool: Elastic.Elasticsearch.QueryDslBoolQuery?
        public var exists: Elastic.Elasticsearch.QueryDslExistsQuery?
        public var ids: Elastic.Elasticsearch.QueryDslIdsQuery?
        public var match: [String: Elastic.Elasticsearch.QueryDslMatchQuery]?
        public var matchAll: Elastic.Elasticsearch.QueryDslMatchAllQuery?
        public var prefix: [String: Elastic.Elasticsearch.QueryDslPrefixQuery]?
        public var range: [String: Elastic.Elasticsearch.QueryDslRangeQuery]?
        public var simpleQueryString: Elastic.Elasticsearch.QueryDslSimpleQueryStringQuery?
        public var term: [String: Elastic.Elasticsearch.QueryDslTermQuery]?
        public var terms: Elastic.Elasticsearch.QueryDslTermsQuery?
        public var wildcard: [String: Elastic.Elasticsearch.QueryDslWildcardQuery]?

        public init(
            bool: Elastic.Elasticsearch.QueryDslBoolQuery? = nil,
            exists: Elastic.Elasticsearch.QueryDslExistsQuery? = nil,
            ids: Elastic.Elasticsearch.QueryDslIdsQuery? = nil,
            match: [String: Elastic.Elasticsearch.QueryDslMatchQuery]? = nil,
            matchAll: Elastic.Elasticsearch.QueryDslMatchAllQuery? = nil,
            prefix: [String: Elastic.Elasticsearch.QueryDslPrefixQuery]? = nil,
            range: [String: Elastic.Elasticsearch.QueryDslRangeQuery]? = nil,
            simpleQueryString: Elastic.Elasticsearch.QueryDslSimpleQueryStringQuery? = nil,
            term: [String: Elastic.Elasticsearch.QueryDslTermQuery]? = nil,
            terms: Elastic.Elasticsearch.QueryDslTermsQuery? = nil,
            wildcard: [String: Elastic.Elasticsearch.QueryDslWildcardQuery]? = nil
        ) {
            self.bool = bool
            self.exists = exists
            self.ids = ids
            self.match = match
            self.matchAll = matchAll
            self.prefix = prefix
            self.range = range
            self.simpleQueryString = simpleQueryString
            self.term = term
            self.terms = terms
            self.wildcard = wildcard
        }
    }
}
