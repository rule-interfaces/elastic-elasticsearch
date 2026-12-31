import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_5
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

extension ElasticElasticsearchContracts1.Search {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Template: Template.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts1.Search.Template.RequestValues.GetQuery2,
                _ request: ElasticElasticsearchContracts1.Search.Template.RequestValues.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Search.Template.Reply.GetQuery
            func callAsFunction(
                _ query: ElasticElasticsearchContracts1.Search.Template.RequestValues.CallAsFunctionQuery2,
                _ request: ElasticElasticsearchContracts1.Search.Template.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Search.Template.Reply.CallAsFunctionQuery
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts1.Search.Template.RequestValues.GetIndexQuery,
                _ request: ElasticElasticsearchContracts1.Search.Template.RequestValues.GetIndex
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Search.Template.Reply.GetIndex
            func callAsFunction(
                index: String,
                _ query: ElasticElasticsearchContracts1.Search.Template.RequestValues.CallAsFunctionIndexQuery,
                _ request: ElasticElasticsearchContracts1.Search.Template.RequestValues.CallAsFunctionIndex
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Search.Template.Reply.CallAsFunctionIndex
        }
    }
}

extension ElasticElasticsearchContracts1.Search.Template: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Search.Template.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_search/template"
        HTTP.Query.form(ElasticElasticsearchContracts1.Search.Template.RequestValues.GetQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts1.Search.Template.RequestValues.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Search.Template.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_search/template"
        HTTP.Query.form(ElasticElasticsearchContracts1.Search.Template.RequestValues.CallAsFunctionQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts1.Search.Template.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Search.Template.GetIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_inference/{}/{}", "_nodes/{}/{}", "_snapshot/{}/{}", "_synonyms/{}/{}")
        \.index
        "_search/template"
        HTTP.Query.form(ElasticElasticsearchContracts1.Search.Template.RequestValues.GetIndexQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts1.Search.Template.RequestValues.GetIndex.self)
    }
}

extension ElasticElasticsearchContracts1.Search.Template.Index: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_create_from/{}/{}", "_inference/{}/{}", "_scripts/{}/{}", "_snapshot/{}/{}")
        \.index
        "_search/template"
        HTTP.Query.form(ElasticElasticsearchContracts1.Search.Template.RequestValues.CallAsFunctionIndexQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts1.Search.Template.RequestValues.CallAsFunctionIndex.self)
    }
}

extension ElasticElasticsearchContracts1.Search.Template {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts1.Search.Template.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery2: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var ccsMinimizeRoundtrips: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var explain: Bool?
        public var ignoreThrottled: Bool?
        public var ignoreUnavailable: Bool?
        public var preference: String?
        public var profile: Bool?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var scroll: String?
        public var searchType: ElasticElasticsearchContracts1.Search.Template.RequestValues.GetQuery2.SearchType?
        public var restTotalHitsAsInt: Bool?
        public var typedKeys: Bool?

        public init(
            allowNoIndices: Bool? = nil,
            ccsMinimizeRoundtrips: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            explain: Bool? = nil,
            ignoreThrottled: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            preference: String? = nil,
            profile: Bool? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            scroll: String? = nil,
            searchType: ElasticElasticsearchContracts1.Search.Template.RequestValues.GetQuery2.SearchType? = nil,
            restTotalHitsAsInt: Bool? = nil,
            typedKeys: Bool? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.ccsMinimizeRoundtrips = ccsMinimizeRoundtrips
            self.expandWildcards = expandWildcards
            self.explain = explain
            self.ignoreThrottled = ignoreThrottled
            self.ignoreUnavailable = ignoreUnavailable
            self.preference = preference
            self.profile = profile
            self.routing = routing
            self.scroll = scroll
            self.searchType = searchType
            self.restTotalHitsAsInt = restTotalHitsAsInt
            self.typedKeys = typedKeys
        }
    }
}

extension ElasticElasticsearchContracts1.Search.Template.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var explain: Bool?
        public var id: String?
        public var params: [String: JSON]?
        public var profile: Bool?
        public var source: Elastic.Elasticsearch.ScriptSource?

        public init(explain: Bool? = nil, id: String? = nil, params: [String: JSON]? = nil, profile: Bool? = nil, source: Elastic.Elasticsearch.ScriptSource? = nil) {
            self.explain = explain
            self.id = id
            self.params = params
            self.profile = profile
            self.source = source
        }
    }
}

extension ElasticElasticsearchContracts1.Search.Template.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery2: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var ccsMinimizeRoundtrips: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var explain: Bool?
        public var ignoreThrottled: Bool?
        public var ignoreUnavailable: Bool?
        public var preference: String?
        public var profile: Bool?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var scroll: String?
        public var searchType: ElasticElasticsearchContracts1.Search.Template.RequestValues.CallAsFunctionQuery2.SearchType?
        public var restTotalHitsAsInt: Bool?
        public var typedKeys: Bool?

        public init(
            allowNoIndices: Bool? = nil,
            ccsMinimizeRoundtrips: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            explain: Bool? = nil,
            ignoreThrottled: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            preference: String? = nil,
            profile: Bool? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            scroll: String? = nil,
            searchType: ElasticElasticsearchContracts1.Search.Template.RequestValues.CallAsFunctionQuery2.SearchType? = nil,
            restTotalHitsAsInt: Bool? = nil,
            typedKeys: Bool? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.ccsMinimizeRoundtrips = ccsMinimizeRoundtrips
            self.expandWildcards = expandWildcards
            self.explain = explain
            self.ignoreThrottled = ignoreThrottled
            self.ignoreUnavailable = ignoreUnavailable
            self.preference = preference
            self.profile = profile
            self.routing = routing
            self.scroll = scroll
            self.searchType = searchType
            self.restTotalHitsAsInt = restTotalHitsAsInt
            self.typedKeys = typedKeys
        }
    }
}

extension ElasticElasticsearchContracts1.Search.Template.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var explain: Bool?
        public var id: String?
        public var params: [String: JSON]?
        public var profile: Bool?
        public var source: Elastic.Elasticsearch.ScriptSource?

        public init(explain: Bool? = nil, id: String? = nil, params: [String: JSON]? = nil, profile: Bool? = nil, source: Elastic.Elasticsearch.ScriptSource? = nil) {
            self.explain = explain
            self.id = id
            self.params = params
            self.profile = profile
            self.source = source
        }
    }
}

extension ElasticElasticsearchContracts1.Search.Template.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var ccsMinimizeRoundtrips: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var explain: Bool?
        public var ignoreThrottled: Bool?
        public var ignoreUnavailable: Bool?
        public var preference: String?
        public var profile: Bool?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var scroll: String?
        public var searchType: ElasticElasticsearchContracts1.Search.Template.RequestValues.GetIndexQuery.SearchType?
        public var restTotalHitsAsInt: Bool?
        public var typedKeys: Bool?

        public init(
            allowNoIndices: Bool? = nil,
            ccsMinimizeRoundtrips: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            explain: Bool? = nil,
            ignoreThrottled: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            preference: String? = nil,
            profile: Bool? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            scroll: String? = nil,
            searchType: ElasticElasticsearchContracts1.Search.Template.RequestValues.GetIndexQuery.SearchType? = nil,
            restTotalHitsAsInt: Bool? = nil,
            typedKeys: Bool? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.ccsMinimizeRoundtrips = ccsMinimizeRoundtrips
            self.expandWildcards = expandWildcards
            self.explain = explain
            self.ignoreThrottled = ignoreThrottled
            self.ignoreUnavailable = ignoreUnavailable
            self.preference = preference
            self.profile = profile
            self.routing = routing
            self.scroll = scroll
            self.searchType = searchType
            self.restTotalHitsAsInt = restTotalHitsAsInt
            self.typedKeys = typedKeys
        }
    }
}

extension ElasticElasticsearchContracts1.Search.Template.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var explain: Bool?
        public var id: String?
        public var params: [String: JSON]?
        public var profile: Bool?
        public var source: Elastic.Elasticsearch.ScriptSource?

        public init(explain: Bool? = nil, id: String? = nil, params: [String: JSON]? = nil, profile: Bool? = nil, source: Elastic.Elasticsearch.ScriptSource? = nil) {
            self.explain = explain
            self.id = id
            self.params = params
            self.profile = profile
            self.source = source
        }
    }
}

extension ElasticElasticsearchContracts1.Search.Template.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var ccsMinimizeRoundtrips: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var explain: Bool?
        public var ignoreThrottled: Bool?
        public var ignoreUnavailable: Bool?
        public var preference: String?
        public var profile: Bool?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var scroll: String?
        public var searchType: ElasticElasticsearchContracts1.Search.Template.RequestValues.CallAsFunctionIndexQuery.SearchType?
        public var restTotalHitsAsInt: Bool?
        public var typedKeys: Bool?

        public init(
            allowNoIndices: Bool? = nil,
            ccsMinimizeRoundtrips: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            explain: Bool? = nil,
            ignoreThrottled: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            preference: String? = nil,
            profile: Bool? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            scroll: String? = nil,
            searchType: ElasticElasticsearchContracts1.Search.Template.RequestValues.CallAsFunctionIndexQuery.SearchType? = nil,
            restTotalHitsAsInt: Bool? = nil,
            typedKeys: Bool? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.ccsMinimizeRoundtrips = ccsMinimizeRoundtrips
            self.expandWildcards = expandWildcards
            self.explain = explain
            self.ignoreThrottled = ignoreThrottled
            self.ignoreUnavailable = ignoreUnavailable
            self.preference = preference
            self.profile = profile
            self.routing = routing
            self.scroll = scroll
            self.searchType = searchType
            self.restTotalHitsAsInt = restTotalHitsAsInt
            self.typedKeys = typedKeys
        }
    }
}

extension ElasticElasticsearchContracts1.Search.Template.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionIndex: Hashable, Sendable, JSON.Coded {
        public var explain: Bool?
        public var id: String?
        public var params: [String: JSON]?
        public var profile: Bool?
        public var source: Elastic.Elasticsearch.ScriptSource?

        public init(explain: Bool? = nil, id: String? = nil, params: [String: JSON]? = nil, profile: Bool? = nil, source: Elastic.Elasticsearch.ScriptSource? = nil) {
            self.explain = explain
            self.id = id
            self.params = params
            self.profile = profile
            self.source = source
        }
    }
}

extension ElasticElasticsearchContracts1.Search.Template {
    public enum Reply {}
}

extension ElasticElasticsearchContracts1.Search.Template.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var took: Int64
        public var timedOut: Bool
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics
        public var hits: Elastic.Elasticsearch.SearchHitsMetadata
        public var aggregations: [String: Elastic.Elasticsearch.AggregationsAggregate]?
        @Named("_clusters")
        public var clusters: Elastic.Elasticsearch.ClusterStatistics?
        public var fields: [String: JSON]?
        public var maxScore: Double?
        public var numReducePhases: Int64?
        public var profile: Elastic.Elasticsearch.SearchProfile?
        public var pitId: String?
        @Named("_scroll_id")
        public var scrollId: String?
        public var suggest: [String: [Elastic.Elasticsearch.SearchSuggest]]?
        public var terminatedEarly: Bool?

        @inline(never)
        public init(
            took: Int64,
            timedOut: Bool,
            shards: Elastic.Elasticsearch.ShardStatistics,
            hits: Elastic.Elasticsearch.SearchHitsMetadata,
            aggregations: [String: Elastic.Elasticsearch.AggregationsAggregate]? = nil,
            clusters: Elastic.Elasticsearch.ClusterStatistics? = nil,
            fields: [String: JSON]? = nil,
            maxScore: Double? = nil,
            numReducePhases: Int64? = nil,
            profile: Elastic.Elasticsearch.SearchProfile? = nil,
            pitId: String? = nil,
            scrollId: String? = nil,
            suggest: [String: [Elastic.Elasticsearch.SearchSuggest]]? = nil,
            terminatedEarly: Bool? = nil
        ) {
            self.took = took
            self.timedOut = timedOut
            self.shards = shards
            self.hits = hits
            self.aggregations = aggregations
            self.clusters = clusters
            self.fields = fields
            self.maxScore = maxScore
            self.numReducePhases = numReducePhases
            self.profile = profile
            self.pitId = pitId
            self.scrollId = scrollId
            self.suggest = suggest
            self.terminatedEarly = terminatedEarly
        }
    }
}

extension ElasticElasticsearchContracts1.Search.Template.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var took: Int64
        public var timedOut: Bool
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics
        public var hits: Elastic.Elasticsearch.SearchHitsMetadata
        public var aggregations: [String: Elastic.Elasticsearch.AggregationsAggregate]?
        @Named("_clusters")
        public var clusters: Elastic.Elasticsearch.ClusterStatistics?
        public var fields: [String: JSON]?
        public var maxScore: Double?
        public var numReducePhases: Int64?
        public var profile: Elastic.Elasticsearch.SearchProfile?
        public var pitId: String?
        @Named("_scroll_id")
        public var scrollId: String?
        public var suggest: [String: [Elastic.Elasticsearch.SearchSuggest]]?
        public var terminatedEarly: Bool?

        @inline(never)
        public init(
            took: Int64,
            timedOut: Bool,
            shards: Elastic.Elasticsearch.ShardStatistics,
            hits: Elastic.Elasticsearch.SearchHitsMetadata,
            aggregations: [String: Elastic.Elasticsearch.AggregationsAggregate]? = nil,
            clusters: Elastic.Elasticsearch.ClusterStatistics? = nil,
            fields: [String: JSON]? = nil,
            maxScore: Double? = nil,
            numReducePhases: Int64? = nil,
            profile: Elastic.Elasticsearch.SearchProfile? = nil,
            pitId: String? = nil,
            scrollId: String? = nil,
            suggest: [String: [Elastic.Elasticsearch.SearchSuggest]]? = nil,
            terminatedEarly: Bool? = nil
        ) {
            self.took = took
            self.timedOut = timedOut
            self.shards = shards
            self.hits = hits
            self.aggregations = aggregations
            self.clusters = clusters
            self.fields = fields
            self.maxScore = maxScore
            self.numReducePhases = numReducePhases
            self.profile = profile
            self.pitId = pitId
            self.scrollId = scrollId
            self.suggest = suggest
            self.terminatedEarly = terminatedEarly
        }
    }
}

extension ElasticElasticsearchContracts1.Search.Template.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var took: Int64
        public var timedOut: Bool
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics
        public var hits: Elastic.Elasticsearch.SearchHitsMetadata
        public var aggregations: [String: Elastic.Elasticsearch.AggregationsAggregate]?
        @Named("_clusters")
        public var clusters: Elastic.Elasticsearch.ClusterStatistics?
        public var fields: [String: JSON]?
        public var maxScore: Double?
        public var numReducePhases: Int64?
        public var profile: Elastic.Elasticsearch.SearchProfile?
        public var pitId: String?
        @Named("_scroll_id")
        public var scrollId: String?
        public var suggest: [String: [Elastic.Elasticsearch.SearchSuggest]]?
        public var terminatedEarly: Bool?

        @inline(never)
        public init(
            took: Int64,
            timedOut: Bool,
            shards: Elastic.Elasticsearch.ShardStatistics,
            hits: Elastic.Elasticsearch.SearchHitsMetadata,
            aggregations: [String: Elastic.Elasticsearch.AggregationsAggregate]? = nil,
            clusters: Elastic.Elasticsearch.ClusterStatistics? = nil,
            fields: [String: JSON]? = nil,
            maxScore: Double? = nil,
            numReducePhases: Int64? = nil,
            profile: Elastic.Elasticsearch.SearchProfile? = nil,
            pitId: String? = nil,
            scrollId: String? = nil,
            suggest: [String: [Elastic.Elasticsearch.SearchSuggest]]? = nil,
            terminatedEarly: Bool? = nil
        ) {
            self.took = took
            self.timedOut = timedOut
            self.shards = shards
            self.hits = hits
            self.aggregations = aggregations
            self.clusters = clusters
            self.fields = fields
            self.maxScore = maxScore
            self.numReducePhases = numReducePhases
            self.profile = profile
            self.pitId = pitId
            self.scrollId = scrollId
            self.suggest = suggest
            self.terminatedEarly = terminatedEarly
        }
    }
}

extension ElasticElasticsearchContracts1.Search.Template.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionIndex: Hashable, Sendable, JSON.Coded {
        public var took: Int64
        public var timedOut: Bool
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics
        public var hits: Elastic.Elasticsearch.SearchHitsMetadata
        public var aggregations: [String: Elastic.Elasticsearch.AggregationsAggregate]?
        @Named("_clusters")
        public var clusters: Elastic.Elasticsearch.ClusterStatistics?
        public var fields: [String: JSON]?
        public var maxScore: Double?
        public var numReducePhases: Int64?
        public var profile: Elastic.Elasticsearch.SearchProfile?
        public var pitId: String?
        @Named("_scroll_id")
        public var scrollId: String?
        public var suggest: [String: [Elastic.Elasticsearch.SearchSuggest]]?
        public var terminatedEarly: Bool?

        @inline(never)
        public init(
            took: Int64,
            timedOut: Bool,
            shards: Elastic.Elasticsearch.ShardStatistics,
            hits: Elastic.Elasticsearch.SearchHitsMetadata,
            aggregations: [String: Elastic.Elasticsearch.AggregationsAggregate]? = nil,
            clusters: Elastic.Elasticsearch.ClusterStatistics? = nil,
            fields: [String: JSON]? = nil,
            maxScore: Double? = nil,
            numReducePhases: Int64? = nil,
            profile: Elastic.Elasticsearch.SearchProfile? = nil,
            pitId: String? = nil,
            scrollId: String? = nil,
            suggest: [String: [Elastic.Elasticsearch.SearchSuggest]]? = nil,
            terminatedEarly: Bool? = nil
        ) {
            self.took = took
            self.timedOut = timedOut
            self.shards = shards
            self.hits = hits
            self.aggregations = aggregations
            self.clusters = clusters
            self.fields = fields
            self.maxScore = maxScore
            self.numReducePhases = numReducePhases
            self.profile = profile
            self.pitId = pitId
            self.scrollId = scrollId
            self.suggest = suggest
            self.terminatedEarly = terminatedEarly
        }
    }
}

extension ElasticElasticsearchContracts1.Search.Template.RequestValues.GetQuery2.SearchType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Search.Template.RequestValues.GetQuery2 {
    public enum SearchType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queryThenFetch = "query_then_fetch"
        case dfsQueryThenFetch = "dfs_query_then_fetch"
    }
}

extension ElasticElasticsearchContracts1.Search.Template.RequestValues.CallAsFunctionQuery2.SearchType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Search.Template.RequestValues.CallAsFunctionQuery2 {
    public enum SearchType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queryThenFetch = "query_then_fetch"
        case dfsQueryThenFetch = "dfs_query_then_fetch"
    }
}

extension ElasticElasticsearchContracts1.Search.Template.RequestValues.GetIndexQuery.SearchType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Search.Template.RequestValues.GetIndexQuery {
    public enum SearchType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queryThenFetch = "query_then_fetch"
        case dfsQueryThenFetch = "dfs_query_then_fetch"
    }
}

extension ElasticElasticsearchContracts1.Search.Template.RequestValues.CallAsFunctionIndexQuery.SearchType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Search.Template.RequestValues.CallAsFunctionIndexQuery {
    public enum SearchType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queryThenFetch = "query_then_fetch"
        case dfsQueryThenFetch = "dfs_query_then_fetch"
    }
}
