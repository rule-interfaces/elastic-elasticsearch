public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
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
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts2.Fleet {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FleetMsearch: FleetMsearch.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues.GetQuery,
                _ request: [Elastic.Elasticsearch.MsearchRequestItem]
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Fleet.FleetMsearch.Reply.GetQuery
            func callAsFunction(
                _ query: ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues.CallAsFunctionQuery,
                _ request: [Elastic.Elasticsearch.MsearchRequestItem]
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Fleet.FleetMsearch.Reply.CallAsFunctionQuery
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues.GetIndexQuery,
                _ request: [Elastic.Elasticsearch.MsearchRequestItem]
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Fleet.FleetMsearch.Reply.GetIndex
            func callAsFunction(
                index: String,
                _ query: ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues.CallAsFunctionIndexQuery,
                _ request: [Elastic.Elasticsearch.MsearchRequestItem]
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Fleet.FleetMsearch.Reply.CallAsFunctionIndex
        }
    }
}

extension ElasticElasticsearchContracts2.Fleet.FleetMsearch: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Fleet.FleetMsearch.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_fleet/_fleet_msearch"
        HTTP.Query.form(ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues.GetQuery.self)
        HTTP.Body.lines(Elastic.Elasticsearch.MsearchRequestItem.self)
    }
}

extension ElasticElasticsearchContracts2.Fleet.FleetMsearch.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_fleet/_fleet_msearch"
        HTTP.Query.form(ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.lines(Elastic.Elasticsearch.MsearchRequestItem.self)
    }
}

extension ElasticElasticsearchContracts2.Fleet.FleetMsearch.GetIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_inference/{}/{}", "_nodes/{}/{}", "_snapshot/{}/{}", "_synonyms/{}/{}")
        \.index
        "_fleet/_fleet_msearch"
        HTTP.Query.form(ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues.GetIndexQuery.self)
        HTTP.Body.lines(Elastic.Elasticsearch.MsearchRequestItem.self)
    }
}

extension ElasticElasticsearchContracts2.Fleet.FleetMsearch.Index: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_create_from/{}/{}", "_inference/{}/{}", "_scripts/{}/{}", "_snapshot/{}/{}")
        \.index
        "_fleet/_fleet_msearch"
        HTTP.Query.form(ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues.CallAsFunctionIndexQuery.self)
        HTTP.Body.lines(Elastic.Elasticsearch.MsearchRequestItem.self)
    }
}

extension ElasticElasticsearchContracts2.Fleet.FleetMsearch {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var ccsMinimizeRoundtrips: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreThrottled: Bool?
        public var ignoreUnavailable: Bool?
        public var maxConcurrentSearches: Int64?
        public var maxConcurrentShardRequests: Int64?
        public var preFilterShardSize: Int64?
        public var searchType: ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues.GetQuery.SearchType?
        public var restTotalHitsAsInt: Bool?
        public var typedKeys: Bool?
        public var waitForCheckpoints: [Int64]?
        public var allowPartialSearchResults: Bool?

        public init(
            allowNoIndices: Bool? = nil,
            ccsMinimizeRoundtrips: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreThrottled: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            maxConcurrentSearches: Int64? = nil,
            maxConcurrentShardRequests: Int64? = nil,
            preFilterShardSize: Int64? = nil,
            searchType: ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues.GetQuery.SearchType? = nil,
            restTotalHitsAsInt: Bool? = nil,
            typedKeys: Bool? = nil,
            waitForCheckpoints: [Int64]? = nil,
            allowPartialSearchResults: Bool? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.ccsMinimizeRoundtrips = ccsMinimizeRoundtrips
            self.expandWildcards = expandWildcards
            self.ignoreThrottled = ignoreThrottled
            self.ignoreUnavailable = ignoreUnavailable
            self.maxConcurrentSearches = maxConcurrentSearches
            self.maxConcurrentShardRequests = maxConcurrentShardRequests
            self.preFilterShardSize = preFilterShardSize
            self.searchType = searchType
            self.restTotalHitsAsInt = restTotalHitsAsInt
            self.typedKeys = typedKeys
            self.waitForCheckpoints = waitForCheckpoints
            self.allowPartialSearchResults = allowPartialSearchResults
        }
    }
}

extension ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var ccsMinimizeRoundtrips: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreThrottled: Bool?
        public var ignoreUnavailable: Bool?
        public var maxConcurrentSearches: Int64?
        public var maxConcurrentShardRequests: Int64?
        public var preFilterShardSize: Int64?
        public var searchType: ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues.CallAsFunctionQuery.SearchType?
        public var restTotalHitsAsInt: Bool?
        public var typedKeys: Bool?
        public var waitForCheckpoints: [Int64]?
        public var allowPartialSearchResults: Bool?

        public init(
            allowNoIndices: Bool? = nil,
            ccsMinimizeRoundtrips: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreThrottled: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            maxConcurrentSearches: Int64? = nil,
            maxConcurrentShardRequests: Int64? = nil,
            preFilterShardSize: Int64? = nil,
            searchType: ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues.CallAsFunctionQuery.SearchType? = nil,
            restTotalHitsAsInt: Bool? = nil,
            typedKeys: Bool? = nil,
            waitForCheckpoints: [Int64]? = nil,
            allowPartialSearchResults: Bool? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.ccsMinimizeRoundtrips = ccsMinimizeRoundtrips
            self.expandWildcards = expandWildcards
            self.ignoreThrottled = ignoreThrottled
            self.ignoreUnavailable = ignoreUnavailable
            self.maxConcurrentSearches = maxConcurrentSearches
            self.maxConcurrentShardRequests = maxConcurrentShardRequests
            self.preFilterShardSize = preFilterShardSize
            self.searchType = searchType
            self.restTotalHitsAsInt = restTotalHitsAsInt
            self.typedKeys = typedKeys
            self.waitForCheckpoints = waitForCheckpoints
            self.allowPartialSearchResults = allowPartialSearchResults
        }
    }
}

extension ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var ccsMinimizeRoundtrips: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreThrottled: Bool?
        public var ignoreUnavailable: Bool?
        public var maxConcurrentSearches: Int64?
        public var maxConcurrentShardRequests: Int64?
        public var preFilterShardSize: Int64?
        public var searchType: ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues.GetIndexQuery.SearchType?
        public var restTotalHitsAsInt: Bool?
        public var typedKeys: Bool?
        public var waitForCheckpoints: [Int64]?
        public var allowPartialSearchResults: Bool?

        public init(
            allowNoIndices: Bool? = nil,
            ccsMinimizeRoundtrips: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreThrottled: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            maxConcurrentSearches: Int64? = nil,
            maxConcurrentShardRequests: Int64? = nil,
            preFilterShardSize: Int64? = nil,
            searchType: ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues.GetIndexQuery.SearchType? = nil,
            restTotalHitsAsInt: Bool? = nil,
            typedKeys: Bool? = nil,
            waitForCheckpoints: [Int64]? = nil,
            allowPartialSearchResults: Bool? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.ccsMinimizeRoundtrips = ccsMinimizeRoundtrips
            self.expandWildcards = expandWildcards
            self.ignoreThrottled = ignoreThrottled
            self.ignoreUnavailable = ignoreUnavailable
            self.maxConcurrentSearches = maxConcurrentSearches
            self.maxConcurrentShardRequests = maxConcurrentShardRequests
            self.preFilterShardSize = preFilterShardSize
            self.searchType = searchType
            self.restTotalHitsAsInt = restTotalHitsAsInt
            self.typedKeys = typedKeys
            self.waitForCheckpoints = waitForCheckpoints
            self.allowPartialSearchResults = allowPartialSearchResults
        }
    }
}

extension ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var ccsMinimizeRoundtrips: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreThrottled: Bool?
        public var ignoreUnavailable: Bool?
        public var maxConcurrentSearches: Int64?
        public var maxConcurrentShardRequests: Int64?
        public var preFilterShardSize: Int64?
        public var searchType: ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues.CallAsFunctionIndexQuery.SearchType?
        public var restTotalHitsAsInt: Bool?
        public var typedKeys: Bool?
        public var waitForCheckpoints: [Int64]?
        public var allowPartialSearchResults: Bool?

        public init(
            allowNoIndices: Bool? = nil,
            ccsMinimizeRoundtrips: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreThrottled: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            maxConcurrentSearches: Int64? = nil,
            maxConcurrentShardRequests: Int64? = nil,
            preFilterShardSize: Int64? = nil,
            searchType: ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues.CallAsFunctionIndexQuery.SearchType? = nil,
            restTotalHitsAsInt: Bool? = nil,
            typedKeys: Bool? = nil,
            waitForCheckpoints: [Int64]? = nil,
            allowPartialSearchResults: Bool? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.ccsMinimizeRoundtrips = ccsMinimizeRoundtrips
            self.expandWildcards = expandWildcards
            self.ignoreThrottled = ignoreThrottled
            self.ignoreUnavailable = ignoreUnavailable
            self.maxConcurrentSearches = maxConcurrentSearches
            self.maxConcurrentShardRequests = maxConcurrentShardRequests
            self.preFilterShardSize = preFilterShardSize
            self.searchType = searchType
            self.restTotalHitsAsInt = restTotalHitsAsInt
            self.typedKeys = typedKeys
            self.waitForCheckpoints = waitForCheckpoints
            self.allowPartialSearchResults = allowPartialSearchResults
        }
    }
}

extension ElasticElasticsearchContracts2.Fleet.FleetMsearch {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.Fleet.FleetMsearch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.MsearchResponseItem]

        public init(docs: [Elastic.Elasticsearch.MsearchResponseItem]) {
            self.docs = docs
        }
    }
}

extension ElasticElasticsearchContracts2.Fleet.FleetMsearch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.MsearchResponseItem]

        public init(docs: [Elastic.Elasticsearch.MsearchResponseItem]) {
            self.docs = docs
        }
    }
}

extension ElasticElasticsearchContracts2.Fleet.FleetMsearch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.MsearchResponseItem]

        public init(docs: [Elastic.Elasticsearch.MsearchResponseItem]) {
            self.docs = docs
        }
    }
}

extension ElasticElasticsearchContracts2.Fleet.FleetMsearch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionIndex: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.MsearchResponseItem]

        public init(docs: [Elastic.Elasticsearch.MsearchResponseItem]) {
            self.docs = docs
        }
    }
}

extension ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues.GetQuery.SearchType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues.GetQuery {
    public enum SearchType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queryThenFetch = "query_then_fetch"
        case dfsQueryThenFetch = "dfs_query_then_fetch"
    }
}

extension ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues.CallAsFunctionQuery.SearchType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues.CallAsFunctionQuery {
    public enum SearchType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queryThenFetch = "query_then_fetch"
        case dfsQueryThenFetch = "dfs_query_then_fetch"
    }
}

extension ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues.GetIndexQuery.SearchType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues.GetIndexQuery {
    public enum SearchType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queryThenFetch = "query_then_fetch"
        case dfsQueryThenFetch = "dfs_query_then_fetch"
    }
}

extension ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues.CallAsFunctionIndexQuery.SearchType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues.CallAsFunctionIndexQuery {
    public enum SearchType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queryThenFetch = "query_then_fetch"
        case dfsQueryThenFetch = "dfs_query_then_fetch"
    }
}
