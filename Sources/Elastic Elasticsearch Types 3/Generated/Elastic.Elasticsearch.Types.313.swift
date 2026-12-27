public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchStats: Hashable, Sendable, JSON.Coded {
        public var fetchCurrent: Int64
        public var fetchTimeInMillis: Int64
        public var fetchTotal: Int64
        public var fetchFailure: Int64
        public var queryCurrent: Int64
        public var queryTimeInMillis: Int64
        public var queryTotal: Int64
        public var queryFailure: Int64
        public var scrollCurrent: Int64
        public var scrollTimeInMillis: Int64
        public var scrollTotal: Int64
        public var suggestCurrent: Int64
        public var suggestTimeInMillis: Int64
        public var suggestTotal: Int64
        public var fetchTime: Elastic.Elasticsearch.Duration?
        public var openContexts: Int64?
        public var queryTime: Elastic.Elasticsearch.Duration?
        public var scrollTime: Elastic.Elasticsearch.Duration?
        public var suggestTime: Elastic.Elasticsearch.Duration?
        public var recentSearchLoad: Double?
        public var groups: [String: Elastic.Elasticsearch.SearchStats]?

        public init(
            fetchCurrent: Int64,
            fetchTimeInMillis: Int64,
            fetchTotal: Int64,
            fetchFailure: Int64,
            queryCurrent: Int64,
            queryTimeInMillis: Int64,
            queryTotal: Int64,
            queryFailure: Int64,
            scrollCurrent: Int64,
            scrollTimeInMillis: Int64,
            scrollTotal: Int64,
            suggestCurrent: Int64,
            suggestTimeInMillis: Int64,
            suggestTotal: Int64,
            fetchTime: Elastic.Elasticsearch.Duration? = nil,
            openContexts: Int64? = nil,
            queryTime: Elastic.Elasticsearch.Duration? = nil,
            scrollTime: Elastic.Elasticsearch.Duration? = nil,
            suggestTime: Elastic.Elasticsearch.Duration? = nil,
            recentSearchLoad: Double? = nil,
            groups: [String: Elastic.Elasticsearch.SearchStats]? = nil
        ) {
            self.fetchCurrent = fetchCurrent
            self.fetchTimeInMillis = fetchTimeInMillis
            self.fetchTotal = fetchTotal
            self.fetchFailure = fetchFailure
            self.queryCurrent = queryCurrent
            self.queryTimeInMillis = queryTimeInMillis
            self.queryTotal = queryTotal
            self.queryFailure = queryFailure
            self.scrollCurrent = scrollCurrent
            self.scrollTimeInMillis = scrollTimeInMillis
            self.scrollTotal = scrollTotal
            self.suggestCurrent = suggestCurrent
            self.suggestTimeInMillis = suggestTimeInMillis
            self.suggestTotal = suggestTotal
            self.fetchTime = fetchTime
            self.openContexts = openContexts
            self.queryTime = queryTime
            self.scrollTime = scrollTime
            self.suggestTime = suggestTime
            self.recentSearchLoad = recentSearchLoad
            self.groups = groups
        }
    }
}
