import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslIntervalsQuery: Hashable, Sendable, JSON.Coded {
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var allOf: Elastic.Elasticsearch.QueryDslIntervalsAllOf?
        public var anyOf: Elastic.Elasticsearch.QueryDslIntervalsAnyOf?
        public var fuzzy: Elastic.Elasticsearch.QueryDslIntervalsFuzzy?
        public var match: Elastic.Elasticsearch.QueryDslIntervalsMatch?
        public var prefix: Elastic.Elasticsearch.QueryDslIntervalsPrefix?
        public var range: Elastic.Elasticsearch.QueryDslIntervalsRange?
        public var regexp: Elastic.Elasticsearch.QueryDslIntervalsRegexp?
        public var wildcard: Elastic.Elasticsearch.QueryDslIntervalsWildcard?

        public init(
            boost: Double? = nil,
            name: String? = nil,
            allOf: Elastic.Elasticsearch.QueryDslIntervalsAllOf? = nil,
            anyOf: Elastic.Elasticsearch.QueryDslIntervalsAnyOf? = nil,
            fuzzy: Elastic.Elasticsearch.QueryDslIntervalsFuzzy? = nil,
            match: Elastic.Elasticsearch.QueryDslIntervalsMatch? = nil,
            prefix: Elastic.Elasticsearch.QueryDslIntervalsPrefix? = nil,
            range: Elastic.Elasticsearch.QueryDslIntervalsRange? = nil,
            regexp: Elastic.Elasticsearch.QueryDslIntervalsRegexp? = nil,
            wildcard: Elastic.Elasticsearch.QueryDslIntervalsWildcard? = nil
        ) {
            self.boost = boost
            self.name = name
            self.allOf = allOf
            self.anyOf = anyOf
            self.fuzzy = fuzzy
            self.match = match
            self.prefix = prefix
            self.range = range
            self.regexp = regexp
            self.wildcard = wildcard
        }
    }
}
