public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_6
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElasticElasticsearchContracts5 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Msearch: Msearch.Interface, Sendable {
        public protocol Interface {
            var template: ElasticElasticsearchContracts5.Msearch.Template { get }
            func get(
                _ query: ElasticElasticsearchContracts5.Msearch.RequestValues.GetQuery,
                _ request: [Elastic.Elasticsearch.MsearchRequestItem]
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.MsearchMultiSearchResult
            func callAsFunction(
                _ query: ElasticElasticsearchContracts5.Msearch.RequestValues.CallAsFunctionQuery,
                _ request: [Elastic.Elasticsearch.MsearchRequestItem]
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.MsearchMultiSearchResult
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts5.Msearch.RequestValues.GetIndexQuery,
                _ request: [Elastic.Elasticsearch.MsearchRequestItem]
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.MsearchMultiSearchResult
            func callAsFunction(
                index: String,
                _ query: ElasticElasticsearchContracts5.Msearch.RequestValues.CallAsFunctionIndexQuery,
                _ request: [Elastic.Elasticsearch.MsearchRequestItem]
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.MsearchMultiSearchResult
        }
    }
}

extension ElasticElasticsearchContracts5.Msearch: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Msearch.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_msearch"
        HTTP.Query.form(ElasticElasticsearchContracts5.Msearch.RequestValues.GetQuery.self)
        HTTP.Body.lines(Elastic.Elasticsearch.MsearchRequestItem.self)
    }
}

extension ElasticElasticsearchContracts5.Msearch.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_msearch"
        HTTP.Query.form(ElasticElasticsearchContracts5.Msearch.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.lines(Elastic.Elasticsearch.MsearchRequestItem.self)
    }
}

extension ElasticElasticsearchContracts5.Msearch.GetIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "_alias/{}",
            "_async_search/{}",
            "_component_template/{}",
            "_connector/{}",
            "_data_stream/{}",
            "_health_report/{}",
            "_index_template/{}",
            "_inference/{}",
            "_info/{}",
            "_nodes/{}",
            "_query_rules/{}",
            "_reindex/{}",
            "_scripts/{}",
            "_settings/{}",
            "_snapshot/{}",
            "_stats/{}",
            "_synonyms/{}",
            "_tasks/{}",
            "_template/{}",
            "_transform/{}"
        )
        \.index
        "_msearch"
        HTTP.Query.form(ElasticElasticsearchContracts5.Msearch.RequestValues.GetIndexQuery.self)
        HTTP.Body.lines(Elastic.Elasticsearch.MsearchRequestItem.self)
    }
}

extension ElasticElasticsearchContracts5.Msearch.Index: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_component_template/{}", "_dangling/{}", "_index_template/{}", "_inference/{}", "_scripts/{}", "_snapshot/{}", "_template/{}")
        \.index
        "_msearch"
        HTTP.Query.form(ElasticElasticsearchContracts5.Msearch.RequestValues.CallAsFunctionIndexQuery.self)
        HTTP.Body.lines(Elastic.Elasticsearch.MsearchRequestItem.self)
    }
}

extension ElasticElasticsearchContracts5.Msearch {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts5.Msearch.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var ccsMinimizeRoundtrips: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreThrottled: Bool?
        public var ignoreUnavailable: Bool?
        public var includeNamedQueriesScore: Bool?
        public var index: Elastic.Elasticsearch.IndicesForm?
        public var maxConcurrentSearches: Int64?
        public var maxConcurrentShardRequests: Int64?
        public var preFilterShardSize: Int64?
        public var restTotalHitsAsInt: Bool?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var searchType: ElasticElasticsearchContracts5.Msearch.RequestValues.GetQuery.SearchType?
        public var typedKeys: Bool?

        public init(
            allowNoIndices: Bool? = nil,
            ccsMinimizeRoundtrips: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreThrottled: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            includeNamedQueriesScore: Bool? = nil,
            index: Elastic.Elasticsearch.IndicesForm? = nil,
            maxConcurrentSearches: Int64? = nil,
            maxConcurrentShardRequests: Int64? = nil,
            preFilterShardSize: Int64? = nil,
            restTotalHitsAsInt: Bool? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            searchType: ElasticElasticsearchContracts5.Msearch.RequestValues.GetQuery.SearchType? = nil,
            typedKeys: Bool? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.ccsMinimizeRoundtrips = ccsMinimizeRoundtrips
            self.expandWildcards = expandWildcards
            self.ignoreThrottled = ignoreThrottled
            self.ignoreUnavailable = ignoreUnavailable
            self.includeNamedQueriesScore = includeNamedQueriesScore
            self.index = index
            self.maxConcurrentSearches = maxConcurrentSearches
            self.maxConcurrentShardRequests = maxConcurrentShardRequests
            self.preFilterShardSize = preFilterShardSize
            self.restTotalHitsAsInt = restTotalHitsAsInt
            self.routing = routing
            self.searchType = searchType
            self.typedKeys = typedKeys
        }
    }
}

extension ElasticElasticsearchContracts5.Msearch.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var ccsMinimizeRoundtrips: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreThrottled: Bool?
        public var ignoreUnavailable: Bool?
        public var includeNamedQueriesScore: Bool?
        public var index: Elastic.Elasticsearch.IndicesForm?
        public var maxConcurrentSearches: Int64?
        public var maxConcurrentShardRequests: Int64?
        public var preFilterShardSize: Int64?
        public var restTotalHitsAsInt: Bool?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var searchType: ElasticElasticsearchContracts5.Msearch.RequestValues.CallAsFunctionQuery.SearchType?
        public var typedKeys: Bool?

        public init(
            allowNoIndices: Bool? = nil,
            ccsMinimizeRoundtrips: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreThrottled: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            includeNamedQueriesScore: Bool? = nil,
            index: Elastic.Elasticsearch.IndicesForm? = nil,
            maxConcurrentSearches: Int64? = nil,
            maxConcurrentShardRequests: Int64? = nil,
            preFilterShardSize: Int64? = nil,
            restTotalHitsAsInt: Bool? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            searchType: ElasticElasticsearchContracts5.Msearch.RequestValues.CallAsFunctionQuery.SearchType? = nil,
            typedKeys: Bool? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.ccsMinimizeRoundtrips = ccsMinimizeRoundtrips
            self.expandWildcards = expandWildcards
            self.ignoreThrottled = ignoreThrottled
            self.ignoreUnavailable = ignoreUnavailable
            self.includeNamedQueriesScore = includeNamedQueriesScore
            self.index = index
            self.maxConcurrentSearches = maxConcurrentSearches
            self.maxConcurrentShardRequests = maxConcurrentShardRequests
            self.preFilterShardSize = preFilterShardSize
            self.restTotalHitsAsInt = restTotalHitsAsInt
            self.routing = routing
            self.searchType = searchType
            self.typedKeys = typedKeys
        }
    }
}

extension ElasticElasticsearchContracts5.Msearch.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var ccsMinimizeRoundtrips: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreThrottled: Bool?
        public var ignoreUnavailable: Bool?
        public var includeNamedQueriesScore: Bool?
        public var index: Elastic.Elasticsearch.IndicesForm?
        public var maxConcurrentSearches: Int64?
        public var maxConcurrentShardRequests: Int64?
        public var preFilterShardSize: Int64?
        public var restTotalHitsAsInt: Bool?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var searchType: ElasticElasticsearchContracts5.Msearch.RequestValues.GetIndexQuery.SearchType?
        public var typedKeys: Bool?

        public init(
            allowNoIndices: Bool? = nil,
            ccsMinimizeRoundtrips: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreThrottled: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            includeNamedQueriesScore: Bool? = nil,
            index: Elastic.Elasticsearch.IndicesForm? = nil,
            maxConcurrentSearches: Int64? = nil,
            maxConcurrentShardRequests: Int64? = nil,
            preFilterShardSize: Int64? = nil,
            restTotalHitsAsInt: Bool? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            searchType: ElasticElasticsearchContracts5.Msearch.RequestValues.GetIndexQuery.SearchType? = nil,
            typedKeys: Bool? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.ccsMinimizeRoundtrips = ccsMinimizeRoundtrips
            self.expandWildcards = expandWildcards
            self.ignoreThrottled = ignoreThrottled
            self.ignoreUnavailable = ignoreUnavailable
            self.includeNamedQueriesScore = includeNamedQueriesScore
            self.index = index
            self.maxConcurrentSearches = maxConcurrentSearches
            self.maxConcurrentShardRequests = maxConcurrentShardRequests
            self.preFilterShardSize = preFilterShardSize
            self.restTotalHitsAsInt = restTotalHitsAsInt
            self.routing = routing
            self.searchType = searchType
            self.typedKeys = typedKeys
        }
    }
}

extension ElasticElasticsearchContracts5.Msearch.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var ccsMinimizeRoundtrips: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreThrottled: Bool?
        public var ignoreUnavailable: Bool?
        public var includeNamedQueriesScore: Bool?
        public var index: Elastic.Elasticsearch.IndicesForm?
        public var maxConcurrentSearches: Int64?
        public var maxConcurrentShardRequests: Int64?
        public var preFilterShardSize: Int64?
        public var restTotalHitsAsInt: Bool?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var searchType: ElasticElasticsearchContracts5.Msearch.RequestValues.CallAsFunctionIndexQuery.SearchType?
        public var typedKeys: Bool?

        public init(
            allowNoIndices: Bool? = nil,
            ccsMinimizeRoundtrips: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreThrottled: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            includeNamedQueriesScore: Bool? = nil,
            index: Elastic.Elasticsearch.IndicesForm? = nil,
            maxConcurrentSearches: Int64? = nil,
            maxConcurrentShardRequests: Int64? = nil,
            preFilterShardSize: Int64? = nil,
            restTotalHitsAsInt: Bool? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            searchType: ElasticElasticsearchContracts5.Msearch.RequestValues.CallAsFunctionIndexQuery.SearchType? = nil,
            typedKeys: Bool? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.ccsMinimizeRoundtrips = ccsMinimizeRoundtrips
            self.expandWildcards = expandWildcards
            self.ignoreThrottled = ignoreThrottled
            self.ignoreUnavailable = ignoreUnavailable
            self.includeNamedQueriesScore = includeNamedQueriesScore
            self.index = index
            self.maxConcurrentSearches = maxConcurrentSearches
            self.maxConcurrentShardRequests = maxConcurrentShardRequests
            self.preFilterShardSize = preFilterShardSize
            self.restTotalHitsAsInt = restTotalHitsAsInt
            self.routing = routing
            self.searchType = searchType
            self.typedKeys = typedKeys
        }
    }
}

extension ElasticElasticsearchContracts5.Msearch.RequestValues.GetQuery.SearchType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts5.Msearch.RequestValues.GetQuery {
    public enum SearchType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queryThenFetch = "query_then_fetch"
        case dfsQueryThenFetch = "dfs_query_then_fetch"
    }
}

extension ElasticElasticsearchContracts5.Msearch.RequestValues.CallAsFunctionQuery.SearchType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts5.Msearch.RequestValues.CallAsFunctionQuery {
    public enum SearchType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queryThenFetch = "query_then_fetch"
        case dfsQueryThenFetch = "dfs_query_then_fetch"
    }
}

extension ElasticElasticsearchContracts5.Msearch.RequestValues.GetIndexQuery.SearchType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts5.Msearch.RequestValues.GetIndexQuery {
    public enum SearchType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queryThenFetch = "query_then_fetch"
        case dfsQueryThenFetch = "dfs_query_then_fetch"
    }
}

extension ElasticElasticsearchContracts5.Msearch.RequestValues.CallAsFunctionIndexQuery.SearchType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts5.Msearch.RequestValues.CallAsFunctionIndexQuery {
    public enum SearchType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queryThenFetch = "query_then_fetch"
        case dfsQueryThenFetch = "dfs_query_then_fetch"
    }
}
