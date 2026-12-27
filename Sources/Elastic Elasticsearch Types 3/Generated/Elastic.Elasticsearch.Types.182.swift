public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MsearchMultisearchHeader: Hashable, Sendable, JSON.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcards?
        public var ignoreUnavailable: Bool?
        public var index: Elastic.Elasticsearch.Indices?
        public var preference: String?
        public var projectRouting: String?
        public var requestCache: Bool?
        public var routing: String?
        public var searchType: Elastic.Elasticsearch.MsearchMultisearchHeader.SearchType?
        public var ccsMinimizeRoundtrips: Bool?
        public var allowPartialSearchResults: Bool?
        public var ignoreThrottled: Bool?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcards? = nil,
            ignoreUnavailable: Bool? = nil,
            index: Elastic.Elasticsearch.Indices? = nil,
            preference: String? = nil,
            projectRouting: String? = nil,
            requestCache: Bool? = nil,
            routing: String? = nil,
            searchType: Elastic.Elasticsearch.MsearchMultisearchHeader.SearchType? = nil,
            ccsMinimizeRoundtrips: Bool? = nil,
            allowPartialSearchResults: Bool? = nil,
            ignoreThrottled: Bool? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.index = index
            self.preference = preference
            self.projectRouting = projectRouting
            self.requestCache = requestCache
            self.routing = routing
            self.searchType = searchType
            self.ccsMinimizeRoundtrips = ccsMinimizeRoundtrips
            self.allowPartialSearchResults = allowPartialSearchResults
            self.ignoreThrottled = ignoreThrottled
        }
    }
}

extension Elastic.Elasticsearch.MsearchMultisearchHeader.SearchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "query_then_fetch": .queryThenFetch
            case "dfs_query_then_fetch": .dfsQueryThenFetch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queryThenFetch: "query_then_fetch"
        case .dfsQueryThenFetch: "dfs_query_then_fetch"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MsearchMultisearchHeader {
    public enum SearchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queryThenFetch
        case dfsQueryThenFetch
        case other(String)
    }
}
