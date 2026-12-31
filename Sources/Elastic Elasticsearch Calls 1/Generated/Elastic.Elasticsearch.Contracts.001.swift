import Coder_Macros
public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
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

extension ElasticElasticsearchContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var asyncSearch: ElasticElasticsearchContracts1.AsyncSearch { get }
            var bulk: ElasticElasticsearchContracts1.Bulk { get }
            var reindex: ElasticElasticsearchContracts1.Reindex { get }
            var cat: ElasticElasticsearchContracts1.Cat { get }
            var ccr: ElasticElasticsearchContracts1.Ccr { get }
            var search: ElasticElasticsearchContracts1.Search { get }
            var pit: ElasticElasticsearchContracts1.Pit { get }
            var cluster: ElasticElasticsearchContracts1.Cluster { get }
            var componentTemplate: ElasticElasticsearchContracts1.ComponentTemplate { get }
            var info: ElasticElasticsearchContracts1.Info { get }
            var remote: ElasticElasticsearchContracts2.Remote { get }
            var connector: ElasticElasticsearchContracts2.Connector { get }
            var count: ElasticElasticsearchContracts2.Count { get }
            var create: ElasticElasticsearchContracts2.Create { get }
            var dangling: ElasticElasticsearchContracts2.Dangling { get }
            var doc: ElasticElasticsearchContracts2.Doc { get }
            var deleteByQuery: ElasticElasticsearchContracts2.DeleteByQuery { get }
            var scripts: ElasticElasticsearchContracts2.Scripts { get }
            var encryption: ElasticElasticsearchContracts2.Encryption { get }
            var enrich: ElasticElasticsearchContracts2.Enrich { get }
            var eql: ElasticElasticsearchContracts2.Eql { get }
            var query: ElasticElasticsearchContracts2.Query { get }
            var source: ElasticElasticsearchContracts2.Source { get }
            var explain: ElasticElasticsearchContracts2.Explain { get }
            var features: ElasticElasticsearchContracts2.Features { get }
            var fieldCaps: ElasticElasticsearchContracts2.FieldCaps { get }
            var fleet: ElasticElasticsearchContracts2.Fleet { get }
            var scriptContext: ElasticElasticsearchContracts2.ScriptContext { get }
            var scriptLanguage: ElasticElasticsearchContracts2.ScriptLanguage { get }
            var graph: ElasticElasticsearchContracts2.Graph { get }
            var healthReport: ElasticElasticsearchContracts2.HealthReport { get }
            var ilm: ElasticElasticsearchContracts2.Ilm { get }
            var block: ElasticElasticsearchContracts3.Block { get }
            var analyze: ElasticElasticsearchContracts3.Analyze { get }
            var migration: ElasticElasticsearchContracts3.Migration { get }
            var cache: ElasticElasticsearchContracts3.Cache { get }
            var clone: ElasticElasticsearchContracts3.Clone { get }
            var dataStream: ElasticElasticsearchContracts3.DataStream { get }
            var createFrom: ElasticElasticsearchContracts3.CreateFrom { get }
            var alias: ElasticElasticsearchContracts3.Alias { get }
            var aliases: ElasticElasticsearchContracts3.Aliases { get }
            var indexTemplate: ElasticElasticsearchContracts3.IndexTemplate { get }
            var template: ElasticElasticsearchContracts3.Template { get }
            var downsample: ElasticElasticsearchContracts3.Downsample { get }
            var lifecycle: ElasticElasticsearchContracts3.Lifecycle { get }
            var fieldUsageStats: ElasticElasticsearchContracts3.FieldUsageStats { get }
            var flush: ElasticElasticsearchContracts3.Flush { get }
            var forcemerge: ElasticElasticsearchContracts3.Forcemerge { get }
            var mapping: ElasticElasticsearchContracts3.Mapping { get }
            var settings: ElasticElasticsearchContracts3.Settings { get }
            var recovery: ElasticElasticsearchContracts3.Recovery { get }
            var refresh: ElasticElasticsearchContracts3.Refresh { get }
            var reloadSearchAnalyzers: ElasticElasticsearchContracts3.ReloadSearchAnalyzers { get }
            var resolve: ElasticElasticsearchContracts3.Resolve { get }
            var rollover: ElasticElasticsearchContracts3.Rollover { get }
            var segments: ElasticElasticsearchContracts3.Segments { get }
            var shardStores: ElasticElasticsearchContracts3.ShardStores { get }
            var shrink: ElasticElasticsearchContracts3.Shrink { get }
            var split: ElasticElasticsearchContracts3.Split { get }
            var stats: ElasticElasticsearchContracts3.Stats { get }
            var validate: ElasticElasticsearchContracts3.Validate { get }
            var inference: ElasticElasticsearchContracts4.Inference { get }
            var ingest: ElasticElasticsearchContracts4.Ingest { get }
            var knnEval: ElasticElasticsearchContracts4.KnnEval { get }
            var license: ElasticElasticsearchContracts4.License { get }
            var logstash: ElasticElasticsearchContracts4.Logstash { get }
            var mget: ElasticElasticsearchContracts4.Mget { get }
            var ml: ElasticElasticsearchContracts5.Ml { get }
            var msearch: ElasticElasticsearchContracts5.Msearch { get }
            var mtermvectors: ElasticElasticsearchContracts5.Mtermvectors { get }
            var nodes: ElasticElasticsearchContracts6.Nodes { get }
            var prometheus: ElasticElasticsearchContracts6.Prometheus { get }
            var queryRules: ElasticElasticsearchContracts6.QueryRules { get }
            var rankEval: ElasticElasticsearchContracts6.RankEval { get }
            var render: ElasticElasticsearchContracts6.Render { get }
            var rollup: ElasticElasticsearchContracts6.Rollup { get }
            var rollupSearch: ElasticElasticsearchContracts6.RollupSearch { get }
            var application: ElasticElasticsearchContracts6.Application { get }
            var mvt: ElasticElasticsearchContracts6.Mvt { get }
            var searchShards: ElasticElasticsearchContracts6.SearchShards { get }
            var searchableSnapshots: ElasticElasticsearchContracts6.SearchableSnapshots { get }
            var snapshot: ElasticElasticsearchContracts6.Snapshot { get }
            var security: ElasticElasticsearchContracts7.Security { get }
            var slm: ElasticElasticsearchContracts7.Slm { get }
            var sql: ElasticElasticsearchContracts7.Sql { get }
            var ssl: ElasticElasticsearchContracts7.Ssl { get }
            var streams: ElasticElasticsearchContracts7.Streams { get }
            var synonyms: ElasticElasticsearchContracts7.Synonyms { get }
            var tasks: ElasticElasticsearchContracts7.Tasks { get }
            var termsEnum: ElasticElasticsearchContracts8.TermsEnum { get }
            var termvectors: ElasticElasticsearchContracts8.Termvectors { get }
            var textStructure: ElasticElasticsearchContracts8.TextStructure { get }
            var transform: ElasticElasticsearchContracts8.Transform { get }
            var update: ElasticElasticsearchContracts8.Update { get }
            var updateByQuery: ElasticElasticsearchContracts8.UpdateByQuery { get }
            var watcher: ElasticElasticsearchContracts8.Watcher { get }
            var xpack: ElasticElasticsearchContracts8.Xpack { get }
            func asyncSearchIndex(
                index: String,
                _ query: ElasticElasticsearchContracts.API.Request.AsyncSearchIndexQuery,
                _ request: ElasticElasticsearchContracts.API.Request.AsyncSearchIndex
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AsyncSearchAsyncSearchDocumentResponseBase
            func deleteByQueryIndex(
                index: String,
                _ query: ElasticElasticsearchContracts.API.Request.DeleteByQueryIndexQuery,
                _ request: ElasticElasticsearchContracts.API.Request.DeleteByQueryIndex
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts.API.Reply.DeleteByQueryIndex
            func close(index: String, _ query: ElasticElasticsearchContracts.API.Request.CloseQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts.API.Reply.Close
            func get(index: String, _ query: ElasticElasticsearchContracts.API.Request.GetIndexQuery) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesIndexState]
            func replace(
                index: String,
                _ query: ElasticElasticsearchContracts.API.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts.API.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts.API.Reply.Replace
            func delete(index: String, _ query: ElasticElasticsearchContracts.API.Request.DeleteQuery) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesResponseBase
            func head(index: String, _ query: ElasticElasticsearchContracts.API.Request.HeadIndexQuery) async throws(Elastic.Elasticsearch.Failure)
            func diskUsage(index: String, _ query: ElasticElasticsearchContracts.API.Request.DiskUsageQuery) async throws(Elastic.Elasticsearch.Failure) -> JSON
            func forcemergeIndex(
                index: String,
                _ query: ElasticElasticsearchContracts.API.Request.ForcemergeIndexQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesForcemergeForceMergeResponseBody
            func open(index: String, _ query: ElasticElasticsearchContracts.API.Request.OpenQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts.API.Reply.Open
            func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts.API.Reply.Get
            func head() async throws(Elastic.Elasticsearch.Failure)
            func pitIndex(
                index: String,
                _ query: ElasticElasticsearchContracts.API.Request.PitIndexQuery,
                _ request: ElasticElasticsearchContracts.API.Request.PitIndex
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts.API.Reply.PitIndex
            func updateByQueryIndex(
                index: String,
                _ query: ElasticElasticsearchContracts.API.Request.UpdateByQueryIndexQuery,
                _ request: ElasticElasticsearchContracts.API.Request.UpdateByQueryIndex
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts.API.Reply.UpdateByQueryIndex
        }
    }
}

extension ElasticElasticsearchContracts.API: HTTP.Interface {}

extension ElasticElasticsearchContracts.API.AsyncSearchIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_component_template/{}", "_dangling/{}", "_index_template/{}", "_inference/{}", "_scripts/{}", "_snapshot/{}", "_template/{}")
        \.index
        "_async_search"
        HTTP.Query.form(ElasticElasticsearchContracts.API.Request.AsyncSearchIndexQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts.API.Request.AsyncSearchIndex.self)
    }
}

extension ElasticElasticsearchContracts.API.DeleteByQueryIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_component_template/{}", "_dangling/{}", "_index_template/{}", "_inference/{}", "_scripts/{}", "_snapshot/{}", "_template/{}")
        \.index
        "_delete_by_query"
        HTTP.Query.form(ElasticElasticsearchContracts.API.Request.DeleteByQueryIndexQuery.self).minimum(1, "sort") { $0.sort?.count }.minimum(1, "stats") { $0.stats?.count }
        HTTP.Body.json(ElasticElasticsearchContracts.API.Request.DeleteByQueryIndex.self)
    }
}

extension ElasticElasticsearchContracts.API.Close: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_component_template/{}", "_dangling/{}", "_index_template/{}", "_inference/{}", "_scripts/{}", "_snapshot/{}", "_template/{}")
        \.index
        "_close"
        HTTP.Query.form(ElasticElasticsearchContracts.API.Request.CloseQuery.self)
    }
}

extension ElasticElasticsearchContracts.API.GetIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "_alias",
            "_analyze",
            "_cat",
            "_component_template",
            "_connector",
            "_count",
            "_dangling",
            "_data_stream",
            "_features",
            "_field_caps",
            "_flush",
            "_health_report",
            "_index_template",
            "_inference",
            "_license",
            "_mapping",
            "_mget",
            "_msearch",
            "_mtermvectors",
            "_nodes",
            "_query_rules",
            "_rank_eval",
            "_recovery",
            "_refresh",
            "_reindex",
            "_script_context",
            "_script_language",
            "_search",
            "_search_shards",
            "_segments",
            "_settings",
            "_shard_stores",
            "_snapshot",
            "_sql",
            "_stats",
            "_synonyms",
            "_tasks",
            "_template",
            "_transform",
            "_xpack"
        )
        \.index
        HTTP.Query.form(ElasticElasticsearchContracts.API.Request.GetIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts.API.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_bulk", "_connector", "_license", "_settings")
        \.index
        HTTP.Query.form(ElasticElasticsearchContracts.API.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts.API.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts.API.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("_license", "_pit")
        \.index
        HTTP.Query.form(ElasticElasticsearchContracts.API.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts.API.HeadIndex: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        \.index
        HTTP.Query.form(ElasticElasticsearchContracts.API.Request.HeadIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts.API.DiskUsage: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_component_template/{}", "_dangling/{}", "_index_template/{}", "_inference/{}", "_scripts/{}", "_snapshot/{}", "_template/{}")
        \.index
        "_disk_usage"
        HTTP.Query.form(ElasticElasticsearchContracts.API.Request.DiskUsageQuery.self)
    }
}

extension ElasticElasticsearchContracts.API.ForcemergeIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_component_template/{}", "_dangling/{}", "_index_template/{}", "_inference/{}", "_scripts/{}", "_snapshot/{}", "_template/{}")
        \.index
        "_forcemerge"
        HTTP.Query.form(ElasticElasticsearchContracts.API.Request.ForcemergeIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts.API.Open: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_component_template/{}", "_dangling/{}", "_index_template/{}", "_inference/{}", "_scripts/{}", "_snapshot/{}", "_template/{}")
        \.index
        "_open"
        HTTP.Query.form(ElasticElasticsearchContracts.API.Request.OpenQuery.self)
    }
}

extension ElasticElasticsearchContracts.API.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
    }
}

extension ElasticElasticsearchContracts.API.Head: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
    }
}

extension ElasticElasticsearchContracts.API.PitIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_component_template/{}", "_dangling/{}", "_index_template/{}", "_inference/{}", "_scripts/{}", "_snapshot/{}", "_template/{}")
        \.index
        "_pit"
        HTTP.Query.form(ElasticElasticsearchContracts.API.Request.PitIndexQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts.API.Request.PitIndex.self)
    }
}

extension ElasticElasticsearchContracts.API.UpdateByQueryIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_component_template/{}", "_dangling/{}", "_index_template/{}", "_inference/{}", "_scripts/{}", "_snapshot/{}", "_template/{}")
        \.index
        "_update_by_query"
        HTTP.Query.form(ElasticElasticsearchContracts.API.Request.UpdateByQueryIndexQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts.API.Request.UpdateByQueryIndex.self)
    }
}

extension ElasticElasticsearchContracts.API {
    public enum Request {}
}

extension ElasticElasticsearchContracts.API.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AsyncSearchIndexQuery: Hashable, Sendable, Form.Coded {
        public var waitForCompletionTimeout: String?
        public var keepAlive: String?
        public var keepOnCompletion: Bool?
        public var allowNoIndices: Bool?
        public var allowPartialSearchResults: Bool?
        public var analyzer: String?
        public var analyzeWildcard: Bool?
        public var batchedReduceSize: Int64?
        public var ccsMinimizeRoundtrips: Bool?
        public var defaultOperator: ElasticElasticsearchContracts.API.Request.AsyncSearchIndexQuery.DefaultOperator?
        public var df: String?
        public var docvalueFields: Elastic.Elasticsearch.FieldsForm?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var explain: Bool?
        public var ignoreThrottled: Bool?
        public var ignoreUnavailable: Bool?
        public var lenient: Bool?
        public var maxConcurrentShardRequests: Int64?
        public var preference: String?
        public var requestCache: Bool?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var searchType: ElasticElasticsearchContracts.API.Request.AsyncSearchIndexQuery.SearchType?
        public var stats: [String]?
        public var storedFields: Elastic.Elasticsearch.FieldsForm?
        public var suggestField: String?
        public var suggestMode: ElasticElasticsearchContracts.API.Request.AsyncSearchIndexQuery.SuggestMode?
        public var suggestSize: Int64?
        public var suggestText: String?
        public var terminateAfter: Int64?
        public var timeout: String?
        public var trackTotalHits: Elastic.Elasticsearch.SearchTrackHitsForm?
        public var trackScores: Bool?
        public var typedKeys: Bool?
        public var restTotalHitsAsInt: Bool?
        public var version: Bool?
        @Named("_source")
        public var source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm?
        @Named("_source_excludes")
        public var sourceExcludes: Elastic.Elasticsearch.FieldsForm?
        @Named("_source_includes")
        public var sourceIncludes: Elastic.Elasticsearch.FieldsForm?
        public var seqNoPrimaryTerm: Bool?
        public var q: String?
        public var size: Int64?
        public var from: Int64?
        public var sort: ElasticElasticsearchContracts.API.Request.AsyncSearchIndexQuery.Sort?

        public init(
            waitForCompletionTimeout: String? = nil,
            keepAlive: String? = nil,
            keepOnCompletion: Bool? = nil,
            allowNoIndices: Bool? = nil,
            allowPartialSearchResults: Bool? = nil,
            analyzer: String? = nil,
            analyzeWildcard: Bool? = nil,
            batchedReduceSize: Int64? = nil,
            ccsMinimizeRoundtrips: Bool? = nil,
            defaultOperator: ElasticElasticsearchContracts.API.Request.AsyncSearchIndexQuery.DefaultOperator? = nil,
            df: String? = nil,
            docvalueFields: Elastic.Elasticsearch.FieldsForm? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            explain: Bool? = nil,
            ignoreThrottled: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            lenient: Bool? = nil,
            maxConcurrentShardRequests: Int64? = nil,
            preference: String? = nil,
            requestCache: Bool? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            searchType: ElasticElasticsearchContracts.API.Request.AsyncSearchIndexQuery.SearchType? = nil,
            stats: [String]? = nil,
            storedFields: Elastic.Elasticsearch.FieldsForm? = nil,
            suggestField: String? = nil,
            suggestMode: ElasticElasticsearchContracts.API.Request.AsyncSearchIndexQuery.SuggestMode? = nil,
            suggestSize: Int64? = nil,
            suggestText: String? = nil,
            terminateAfter: Int64? = nil,
            timeout: String? = nil,
            trackTotalHits: Elastic.Elasticsearch.SearchTrackHitsForm? = nil,
            trackScores: Bool? = nil,
            typedKeys: Bool? = nil,
            restTotalHitsAsInt: Bool? = nil,
            version: Bool? = nil,
            source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm? = nil,
            sourceExcludes: Elastic.Elasticsearch.FieldsForm? = nil,
            sourceIncludes: Elastic.Elasticsearch.FieldsForm? = nil,
            seqNoPrimaryTerm: Bool? = nil,
            q: String? = nil,
            size: Int64? = nil,
            from: Int64? = nil,
            sort: ElasticElasticsearchContracts.API.Request.AsyncSearchIndexQuery.Sort? = nil
        ) {
            self.waitForCompletionTimeout = waitForCompletionTimeout
            self.keepAlive = keepAlive
            self.keepOnCompletion = keepOnCompletion
            self.allowNoIndices = allowNoIndices
            self.allowPartialSearchResults = allowPartialSearchResults
            self.analyzer = analyzer
            self.analyzeWildcard = analyzeWildcard
            self.batchedReduceSize = batchedReduceSize
            self.ccsMinimizeRoundtrips = ccsMinimizeRoundtrips
            self.defaultOperator = defaultOperator
            self.df = df
            self.docvalueFields = docvalueFields
            self.expandWildcards = expandWildcards
            self.explain = explain
            self.ignoreThrottled = ignoreThrottled
            self.ignoreUnavailable = ignoreUnavailable
            self.lenient = lenient
            self.maxConcurrentShardRequests = maxConcurrentShardRequests
            self.preference = preference
            self.requestCache = requestCache
            self.routing = routing
            self.searchType = searchType
            self.stats = stats
            self.storedFields = storedFields
            self.suggestField = suggestField
            self.suggestMode = suggestMode
            self.suggestSize = suggestSize
            self.suggestText = suggestText
            self.terminateAfter = terminateAfter
            self.timeout = timeout
            self.trackTotalHits = trackTotalHits
            self.trackScores = trackScores
            self.typedKeys = typedKeys
            self.restTotalHitsAsInt = restTotalHitsAsInt
            self.version = version
            self.source = source
            self.sourceExcludes = sourceExcludes
            self.sourceIncludes = sourceIncludes
            self.seqNoPrimaryTerm = seqNoPrimaryTerm
            self.q = q
            self.size = size
            self.from = from
            self.sort = sort
        }
    }
}

extension ElasticElasticsearchContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AsyncSearchIndex: Hashable, Sendable, JSON.Coded {
        public var aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]?
        public var collapse: Elastic.Elasticsearch.SearchFieldCollapse?
        public var explain: Bool?
        public var ext: [String: JSON]?
        public var from: Int64?
        public var highlight: Elastic.Elasticsearch.SearchHighlight?
        public var trackTotalHits: Elastic.Elasticsearch.SearchTrackHits?
        public var indicesBoost: [[String: Double]]?
        public var docvalueFields: [Elastic.Elasticsearch.QueryDslFieldAndFormat]?
        public var knn: ElasticElasticsearchContracts.API.Request.AsyncSearchIndex.Knn?
        public var minScore: Double?
        public var postFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var profile: Bool?
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var rescore: ElasticElasticsearchContracts.API.Request.AsyncSearchIndex.Rescore?
        public var scriptFields: [String: Elastic.Elasticsearch.ScriptField]?
        public var searchAfter: [Elastic.Elasticsearch.FieldValue]?
        public var size: Int64?
        public var slice: Elastic.Elasticsearch.SlicedScroll?
        public var sort: Elastic.Elasticsearch.Sort?
        @Named("_source")
        public var source: Elastic.Elasticsearch.SearchSourceConfig?
        public var fields: [Elastic.Elasticsearch.QueryDslFieldAndFormat]?
        public var suggest: Elastic.Elasticsearch.SearchSuggester?
        public var terminateAfter: Int64?
        public var timeout: String?
        public var trackScores: Bool?
        public var version: Bool?
        public var seqNoPrimaryTerm: Bool?
        public var storedFields: Elastic.Elasticsearch.Fields?
        public var pit: Elastic.Elasticsearch.SearchPointInTimeReference?
        public var runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]?
        public var stats: [String]?

        @inline(never)
        public init(
            aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]? = nil,
            collapse: Elastic.Elasticsearch.SearchFieldCollapse? = nil,
            explain: Bool? = nil,
            ext: [String: JSON]? = nil,
            from: Int64? = nil,
            highlight: Elastic.Elasticsearch.SearchHighlight? = nil,
            trackTotalHits: Elastic.Elasticsearch.SearchTrackHits? = nil,
            indicesBoost: [[String: Double]]? = nil,
            docvalueFields: [Elastic.Elasticsearch.QueryDslFieldAndFormat]? = nil,
            knn: ElasticElasticsearchContracts.API.Request.AsyncSearchIndex.Knn? = nil,
            minScore: Double? = nil,
            postFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            profile: Bool? = nil,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            rescore: ElasticElasticsearchContracts.API.Request.AsyncSearchIndex.Rescore? = nil,
            scriptFields: [String: Elastic.Elasticsearch.ScriptField]? = nil,
            searchAfter: [Elastic.Elasticsearch.FieldValue]? = nil,
            size: Int64? = nil,
            slice: Elastic.Elasticsearch.SlicedScroll? = nil,
            sort: Elastic.Elasticsearch.Sort? = nil,
            source: Elastic.Elasticsearch.SearchSourceConfig? = nil,
            fields: [Elastic.Elasticsearch.QueryDslFieldAndFormat]? = nil,
            suggest: Elastic.Elasticsearch.SearchSuggester? = nil,
            terminateAfter: Int64? = nil,
            timeout: String? = nil,
            trackScores: Bool? = nil,
            version: Bool? = nil,
            seqNoPrimaryTerm: Bool? = nil,
            storedFields: Elastic.Elasticsearch.Fields? = nil,
            pit: Elastic.Elasticsearch.SearchPointInTimeReference? = nil,
            runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]? = nil,
            stats: [String]? = nil
        ) {
            self.aggregations = aggregations
            self.collapse = collapse
            self.explain = explain
            self.ext = ext
            self.from = from
            self.highlight = highlight
            self.trackTotalHits = trackTotalHits
            self.indicesBoost = indicesBoost
            self.docvalueFields = docvalueFields
            self.knn = knn
            self.minScore = minScore
            self.postFilter = postFilter
            self.profile = profile
            self.query = query
            self.rescore = rescore
            self.scriptFields = scriptFields
            self.searchAfter = searchAfter
            self.size = size
            self.slice = slice
            self.sort = sort
            self.source = source
            self.fields = fields
            self.suggest = suggest
            self.terminateAfter = terminateAfter
            self.timeout = timeout
            self.trackScores = trackScores
            self.version = version
            self.seqNoPrimaryTerm = seqNoPrimaryTerm
            self.storedFields = storedFields
            self.pit = pit
            self.runtimeMappings = runtimeMappings
            self.stats = stats
        }
    }
}

extension ElasticElasticsearchContracts.API.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteByQueryIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var analyzer: String?
        public var analyzeWildcard: Bool?
        public var conflicts: ElasticElasticsearchContracts.API.Request.DeleteByQueryIndexQuery.Conflicts?
        public var defaultOperator: ElasticElasticsearchContracts.API.Request.DeleteByQueryIndexQuery.DefaultOperator?
        public var df: String?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var from: Int64?
        public var ignoreUnavailable: Bool?
        public var lenient: Bool?
        public var maxDocs: Int64?
        public var preference: String?
        public var refresh: Bool?
        public var requestCache: Bool?
        public var requestsPerSecond: Double?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var q: String?
        public var scroll: String?
        public var scrollSize: Int64?
        public var searchTimeout: String?
        public var searchType: ElasticElasticsearchContracts.API.Request.DeleteByQueryIndexQuery.SearchType?
        public var slices: Elastic.Elasticsearch.TypesSlicesForm?
        public var sort: [String]?
        public var stats: [String]?
        public var terminateAfter: Int64?
        public var timeout: String?
        public var version: Bool?
        public var waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm?
        public var waitForCompletion: Bool?

        public init(
            allowNoIndices: Bool? = nil,
            analyzer: String? = nil,
            analyzeWildcard: Bool? = nil,
            conflicts: ElasticElasticsearchContracts.API.Request.DeleteByQueryIndexQuery.Conflicts? = nil,
            defaultOperator: ElasticElasticsearchContracts.API.Request.DeleteByQueryIndexQuery.DefaultOperator? = nil,
            df: String? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            from: Int64? = nil,
            ignoreUnavailable: Bool? = nil,
            lenient: Bool? = nil,
            maxDocs: Int64? = nil,
            preference: String? = nil,
            refresh: Bool? = nil,
            requestCache: Bool? = nil,
            requestsPerSecond: Double? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            q: String? = nil,
            scroll: String? = nil,
            scrollSize: Int64? = nil,
            searchTimeout: String? = nil,
            searchType: ElasticElasticsearchContracts.API.Request.DeleteByQueryIndexQuery.SearchType? = nil,
            slices: Elastic.Elasticsearch.TypesSlicesForm? = nil,
            sort: [String]? = nil,
            stats: [String]? = nil,
            terminateAfter: Int64? = nil,
            timeout: String? = nil,
            version: Bool? = nil,
            waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil,
            waitForCompletion: Bool? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.analyzer = analyzer
            self.analyzeWildcard = analyzeWildcard
            self.conflicts = conflicts
            self.defaultOperator = defaultOperator
            self.df = df
            self.expandWildcards = expandWildcards
            self.from = from
            self.ignoreUnavailable = ignoreUnavailable
            self.lenient = lenient
            self.maxDocs = maxDocs
            self.preference = preference
            self.refresh = refresh
            self.requestCache = requestCache
            self.requestsPerSecond = requestsPerSecond
            self.routing = routing
            self.q = q
            self.scroll = scroll
            self.scrollSize = scrollSize
            self.searchTimeout = searchTimeout
            self.searchType = searchType
            self.slices = slices
            self.sort = sort
            self.stats = stats
            self.terminateAfter = terminateAfter
            self.timeout = timeout
            self.version = version
            self.waitForActiveShards = waitForActiveShards
            self.waitForCompletion = waitForCompletion
        }
    }
}

extension ElasticElasticsearchContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteByQueryIndex: Hashable, Sendable, JSON.Coded {
        public var maxDocs: Int64?
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]?
        public var slice: Elastic.Elasticsearch.SlicedScroll?
        public var sort: Elastic.Elasticsearch.Sort?

        public init(
            maxDocs: Int64? = nil,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]? = nil,
            slice: Elastic.Elasticsearch.SlicedScroll? = nil,
            sort: Elastic.Elasticsearch.Sort? = nil
        ) {
            self.maxDocs = maxDocs
            self.query = query
            self.runtimeMappings = runtimeMappings
            self.slice = slice
            self.sort = sort
        }
    }
}

extension ElasticElasticsearchContracts.API.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CloseQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var masterTimeout: String?
        public var timeout: String?
        public var waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreUnavailable: Bool? = nil,
            masterTimeout: String? = nil,
            timeout: String? = nil,
            waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.masterTimeout = masterTimeout
            self.timeout = timeout
            self.waitForActiveShards = waitForActiveShards
        }
    }
}

extension ElasticElasticsearchContracts.API.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var flatSettings: Bool?
        public var ignoreUnavailable: Bool?
        public var includeDefaults: Bool?
        public var local: Bool?
        public var masterTimeout: String?
        public var features: Elastic.Elasticsearch.IndicesGetFeaturesForm?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            flatSettings: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            includeDefaults: Bool? = nil,
            local: Bool? = nil,
            masterTimeout: String? = nil,
            features: Elastic.Elasticsearch.IndicesGetFeaturesForm? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.flatSettings = flatSettings
            self.ignoreUnavailable = ignoreUnavailable
            self.includeDefaults = includeDefaults
            self.local = local
            self.masterTimeout = masterTimeout
            self.features = features
        }
    }
}

extension ElasticElasticsearchContracts.API.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var timeout: String?
        public var waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm?

        public init(masterTimeout: String? = nil, timeout: String? = nil, waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil) {
            self.masterTimeout = masterTimeout
            self.timeout = timeout
            self.waitForActiveShards = waitForActiveShards
        }
    }
}

extension ElasticElasticsearchContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var aliases: [String: Elastic.Elasticsearch.IndicesAlias]?
        public var mappings: Elastic.Elasticsearch.MappingTypeMapping?
        public var settings: Elastic.Elasticsearch.IndicesIndexSettings?

        @inline(never)
        public init(
            aliases: [String: Elastic.Elasticsearch.IndicesAlias]? = nil,
            mappings: Elastic.Elasticsearch.MappingTypeMapping? = nil,
            settings: Elastic.Elasticsearch.IndicesIndexSettings? = nil
        ) {
            self.aliases = aliases
            self.mappings = mappings
            self.settings = settings
        }
    }
}

extension ElasticElasticsearchContracts.API.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var masterTimeout: String?
        public var timeout: String?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreUnavailable: Bool? = nil,
            masterTimeout: String? = nil,
            timeout: String? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts.API.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct HeadIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var flatSettings: Bool?
        public var ignoreUnavailable: Bool?
        public var includeDefaults: Bool?
        public var local: Bool?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            flatSettings: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            includeDefaults: Bool? = nil,
            local: Bool? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.flatSettings = flatSettings
            self.ignoreUnavailable = ignoreUnavailable
            self.includeDefaults = includeDefaults
            self.local = local
        }
    }
}

extension ElasticElasticsearchContracts.API.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DiskUsageQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var flush: Bool?
        public var ignoreUnavailable: Bool?
        public var runExpensiveTasks: Bool?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            flush: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            runExpensiveTasks: Bool? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.flush = flush
            self.ignoreUnavailable = ignoreUnavailable
            self.runExpensiveTasks = runExpensiveTasks
        }
    }
}

extension ElasticElasticsearchContracts.API.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ForcemergeIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var flush: Bool?
        public var ignoreUnavailable: Bool?
        public var maxNumSegments: Int64?
        public var onlyExpungeDeletes: Bool?
        public var waitForCompletion: Bool?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            flush: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            maxNumSegments: Int64? = nil,
            onlyExpungeDeletes: Bool? = nil,
            waitForCompletion: Bool? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.flush = flush
            self.ignoreUnavailable = ignoreUnavailable
            self.maxNumSegments = maxNumSegments
            self.onlyExpungeDeletes = onlyExpungeDeletes
            self.waitForCompletion = waitForCompletion
        }
    }
}

extension ElasticElasticsearchContracts.API.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct OpenQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var masterTimeout: String?
        public var timeout: String?
        public var waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreUnavailable: Bool? = nil,
            masterTimeout: String? = nil,
            timeout: String? = nil,
            waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.masterTimeout = masterTimeout
            self.timeout = timeout
            self.waitForActiveShards = waitForActiveShards
        }
    }
}

extension ElasticElasticsearchContracts.API.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PitIndexQuery: Hashable, Sendable, Form.Coded {
        public var keepAlive: String
        public var ignoreUnavailable: Bool?
        public var preference: String?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var allowPartialSearchResults: Bool?
        public var maxConcurrentShardRequests: Int64?

        public init(
            keepAlive: String,
            ignoreUnavailable: Bool? = nil,
            preference: String? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            allowPartialSearchResults: Bool? = nil,
            maxConcurrentShardRequests: Int64? = nil
        ) {
            self.keepAlive = keepAlive
            self.ignoreUnavailable = ignoreUnavailable
            self.preference = preference
            self.routing = routing
            self.expandWildcards = expandWildcards
            self.allowPartialSearchResults = allowPartialSearchResults
            self.maxConcurrentShardRequests = maxConcurrentShardRequests
        }
    }
}

extension ElasticElasticsearchContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PitIndex: Hashable, Sendable, JSON.Coded {
        public var indexFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?

        public init(indexFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil) {
            self.indexFilter = indexFilter
        }
    }
}

extension ElasticElasticsearchContracts.API.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateByQueryIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var analyzer: String?
        public var analyzeWildcard: Bool?
        public var conflicts: ElasticElasticsearchContracts.API.Request.UpdateByQueryIndexQuery.Conflicts?
        public var defaultOperator: ElasticElasticsearchContracts.API.Request.UpdateByQueryIndexQuery.DefaultOperator?
        public var df: String?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var from: Int64?
        public var ignoreUnavailable: Bool?
        public var lenient: Bool?
        public var maxDocs: Int64?
        public var pipeline: String?
        public var preference: String?
        public var q: String?
        public var refresh: Bool?
        public var requestCache: Bool?
        public var requestsPerSecond: Double?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var scroll: String?
        public var scrollSize: Int64?
        public var searchTimeout: String?
        public var searchType: ElasticElasticsearchContracts.API.Request.UpdateByQueryIndexQuery.SearchType?
        public var slices: Elastic.Elasticsearch.TypesSlicesForm?
        public var sort: [String]?
        public var stats: [String]?
        public var terminateAfter: Int64?
        public var timeout: String?
        public var version: Bool?
        public var versionType: Bool?
        public var waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm?
        public var waitForCompletion: Bool?

        public init(
            allowNoIndices: Bool? = nil,
            analyzer: String? = nil,
            analyzeWildcard: Bool? = nil,
            conflicts: ElasticElasticsearchContracts.API.Request.UpdateByQueryIndexQuery.Conflicts? = nil,
            defaultOperator: ElasticElasticsearchContracts.API.Request.UpdateByQueryIndexQuery.DefaultOperator? = nil,
            df: String? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            from: Int64? = nil,
            ignoreUnavailable: Bool? = nil,
            lenient: Bool? = nil,
            maxDocs: Int64? = nil,
            pipeline: String? = nil,
            preference: String? = nil,
            q: String? = nil,
            refresh: Bool? = nil,
            requestCache: Bool? = nil,
            requestsPerSecond: Double? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            scroll: String? = nil,
            scrollSize: Int64? = nil,
            searchTimeout: String? = nil,
            searchType: ElasticElasticsearchContracts.API.Request.UpdateByQueryIndexQuery.SearchType? = nil,
            slices: Elastic.Elasticsearch.TypesSlicesForm? = nil,
            sort: [String]? = nil,
            stats: [String]? = nil,
            terminateAfter: Int64? = nil,
            timeout: String? = nil,
            version: Bool? = nil,
            versionType: Bool? = nil,
            waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil,
            waitForCompletion: Bool? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.analyzer = analyzer
            self.analyzeWildcard = analyzeWildcard
            self.conflicts = conflicts
            self.defaultOperator = defaultOperator
            self.df = df
            self.expandWildcards = expandWildcards
            self.from = from
            self.ignoreUnavailable = ignoreUnavailable
            self.lenient = lenient
            self.maxDocs = maxDocs
            self.pipeline = pipeline
            self.preference = preference
            self.q = q
            self.refresh = refresh
            self.requestCache = requestCache
            self.requestsPerSecond = requestsPerSecond
            self.routing = routing
            self.scroll = scroll
            self.scrollSize = scrollSize
            self.searchTimeout = searchTimeout
            self.searchType = searchType
            self.slices = slices
            self.sort = sort
            self.stats = stats
            self.terminateAfter = terminateAfter
            self.timeout = timeout
            self.version = version
            self.versionType = versionType
            self.waitForActiveShards = waitForActiveShards
            self.waitForCompletion = waitForCompletion
        }
    }
}

extension ElasticElasticsearchContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateByQueryIndex: Hashable, Sendable, JSON.Coded {
        public var maxDocs: Int64?
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]?
        public var script: Elastic.Elasticsearch.Script?
        public var slice: Elastic.Elasticsearch.SlicedScroll?
        public var conflicts: ElasticElasticsearchContracts.API.Request.UpdateByQueryIndex.Conflicts?

        public init(
            maxDocs: Int64? = nil,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]? = nil,
            script: Elastic.Elasticsearch.Script? = nil,
            slice: Elastic.Elasticsearch.SlicedScroll? = nil,
            conflicts: ElasticElasticsearchContracts.API.Request.UpdateByQueryIndex.Conflicts? = nil
        ) {
            self.maxDocs = maxDocs
            self.query = query
            self.runtimeMappings = runtimeMappings
            self.script = script
            self.slice = slice
            self.conflicts = conflicts
        }
    }
}

extension ElasticElasticsearchContracts.API {
    public enum Reply {}
}

extension ElasticElasticsearchContracts.API.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteByQueryIndex: Hashable, Sendable, JSON.Coded {
        public var batches: Int64?
        public var deleted: Int64?
        public var failures: [Elastic.Elasticsearch.BulkByPaginatedSearchFailure]?
        public var noops: Int64?
        public var requestsPerSecond: Double?
        public var retries: Elastic.Elasticsearch.Retries?
        public var sliceId: Int64?
        public var slices: [Elastic.Elasticsearch.ReindexStatus]?
        public var task: String?
        public var throttled: Elastic.Elasticsearch.Duration?
        public var throttledMillis: Int64?
        public var throttledUntil: Elastic.Elasticsearch.Duration?
        public var throttledUntilMillis: Int64?
        public var timedOut: Bool?
        public var took: Int64?
        public var total: Int64?
        public var versionConflicts: Int64?

        public init(
            batches: Int64? = nil,
            deleted: Int64? = nil,
            failures: [Elastic.Elasticsearch.BulkByPaginatedSearchFailure]? = nil,
            noops: Int64? = nil,
            requestsPerSecond: Double? = nil,
            retries: Elastic.Elasticsearch.Retries? = nil,
            sliceId: Int64? = nil,
            slices: [Elastic.Elasticsearch.ReindexStatus]? = nil,
            task: String? = nil,
            throttled: Elastic.Elasticsearch.Duration? = nil,
            throttledMillis: Int64? = nil,
            throttledUntil: Elastic.Elasticsearch.Duration? = nil,
            throttledUntilMillis: Int64? = nil,
            timedOut: Bool? = nil,
            took: Int64? = nil,
            total: Int64? = nil,
            versionConflicts: Int64? = nil
        ) {
            self.batches = batches
            self.deleted = deleted
            self.failures = failures
            self.noops = noops
            self.requestsPerSecond = requestsPerSecond
            self.retries = retries
            self.sliceId = sliceId
            self.slices = slices
            self.task = task
            self.throttled = throttled
            self.throttledMillis = throttledMillis
            self.throttledUntil = throttledUntil
            self.throttledUntilMillis = throttledUntilMillis
            self.timedOut = timedOut
            self.took = took
            self.total = total
            self.versionConflicts = versionConflicts
        }
    }
}

extension ElasticElasticsearchContracts.API.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Close: Hashable, Sendable, JSON.Coded {
        public var acknowledged: Bool
        public var indices: [String: Elastic.Elasticsearch.IndicesCloseCloseIndexResult]
        public var shardsAcknowledged: Bool

        public init(acknowledged: Bool, indices: [String: Elastic.Elasticsearch.IndicesCloseCloseIndexResult], shardsAcknowledged: Bool) {
            self.acknowledged = acknowledged
            self.indices = indices
            self.shardsAcknowledged = shardsAcknowledged
        }
    }
}

extension ElasticElasticsearchContracts.API.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var index: String
        public var shardsAcknowledged: Bool
        public var acknowledged: Bool

        public init(index: String, shardsAcknowledged: Bool, acknowledged: Bool) {
            self.index = index
            self.shardsAcknowledged = shardsAcknowledged
            self.acknowledged = acknowledged
        }
    }
}

extension ElasticElasticsearchContracts.API.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Open: Hashable, Sendable, JSON.Coded {
        public var acknowledged: Bool
        public var shardsAcknowledged: Bool

        public init(acknowledged: Bool, shardsAcknowledged: Bool) {
            self.acknowledged = acknowledged
            self.shardsAcknowledged = shardsAcknowledged
        }
    }
}

extension ElasticElasticsearchContracts.API.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var clusterName: String
        public var clusterUuid: String
        public var name: String
        public var tagline: String
        public var version: Elastic.Elasticsearch.ElasticsearchVersionInfo

        public init(clusterName: String, clusterUuid: String, name: String, tagline: String, version: Elastic.Elasticsearch.ElasticsearchVersionInfo) {
            self.clusterName = clusterName
            self.clusterUuid = clusterUuid
            self.name = name
            self.tagline = tagline
            self.version = version
        }
    }
}

extension ElasticElasticsearchContracts.API.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PitIndex: Hashable, Sendable, JSON.Coded {
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics
        public var id: String
        @Named("_clusters")
        public var clusters: Elastic.Elasticsearch.ClusterStatistics?

        public init(shards: Elastic.Elasticsearch.ShardStatistics, id: String, clusters: Elastic.Elasticsearch.ClusterStatistics? = nil) {
            self.shards = shards
            self.id = id
            self.clusters = clusters
        }
    }
}

extension ElasticElasticsearchContracts.API.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateByQueryIndex: Hashable, Sendable, JSON.Coded {
        public var batches: Int64?
        public var failures: [Elastic.Elasticsearch.BulkByPaginatedSearchFailure]?
        public var noops: Int64?
        public var deleted: Int64?
        public var requestsPerSecond: Double?
        public var retries: Elastic.Elasticsearch.Retries?
        public var slices: [Elastic.Elasticsearch.ReindexStatus]?
        public var task: String?
        public var timedOut: Bool?
        public var took: Int64?
        public var total: Int64?
        public var updated: Int64?
        public var versionConflicts: Int64?
        public var throttled: Elastic.Elasticsearch.Duration?
        public var throttledMillis: Int64?
        public var throttledUntil: Elastic.Elasticsearch.Duration?
        public var throttledUntilMillis: Int64?

        public init(
            batches: Int64? = nil,
            failures: [Elastic.Elasticsearch.BulkByPaginatedSearchFailure]? = nil,
            noops: Int64? = nil,
            deleted: Int64? = nil,
            requestsPerSecond: Double? = nil,
            retries: Elastic.Elasticsearch.Retries? = nil,
            slices: [Elastic.Elasticsearch.ReindexStatus]? = nil,
            task: String? = nil,
            timedOut: Bool? = nil,
            took: Int64? = nil,
            total: Int64? = nil,
            updated: Int64? = nil,
            versionConflicts: Int64? = nil,
            throttled: Elastic.Elasticsearch.Duration? = nil,
            throttledMillis: Int64? = nil,
            throttledUntil: Elastic.Elasticsearch.Duration? = nil,
            throttledUntilMillis: Int64? = nil
        ) {
            self.batches = batches
            self.failures = failures
            self.noops = noops
            self.deleted = deleted
            self.requestsPerSecond = requestsPerSecond
            self.retries = retries
            self.slices = slices
            self.task = task
            self.timedOut = timedOut
            self.took = took
            self.total = total
            self.updated = updated
            self.versionConflicts = versionConflicts
            self.throttled = throttled
            self.throttledMillis = throttledMillis
            self.throttledUntil = throttledUntil
            self.throttledUntilMillis = throttledUntilMillis
        }
    }
}

extension ElasticElasticsearchContracts.API.Request.AsyncSearchIndexQuery.DefaultOperator {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts.API.Request.AsyncSearchIndexQuery.SearchType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts.API.Request.AsyncSearchIndexQuery.SuggestMode {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts.API.Request.AsyncSearchIndexQuery.Sort {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Elastic.Elasticsearch.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts.API.Request.AsyncSearchIndexQuery {
    public enum DefaultOperator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case and
        case and2 = "AND"
        case or
        case or2 = "OR"
    }
}

extension ElasticElasticsearchContracts.API.Request.AsyncSearchIndexQuery {
    public enum SearchType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queryThenFetch = "query_then_fetch"
        case dfsQueryThenFetch = "dfs_query_then_fetch"
    }
}

extension ElasticElasticsearchContracts.API.Request.AsyncSearchIndexQuery {
    public enum SuggestMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case missing
        case popular
        case always
    }
}

extension ElasticElasticsearchContracts.API.Request.AsyncSearchIndexQuery {
    public indirect enum Sort: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension ElasticElasticsearchContracts.API.Request.AsyncSearchIndex.Knn {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["field"]) { return .knnSearch(try Elastic.Elasticsearch.KnnSearch.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.KnnSearch.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .knnSearch(let value): try Elastic.Elasticsearch.KnnSearch.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.KnnSearch.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts.API.Request.AsyncSearchIndex.Rescore {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .searchRescore(try Elastic.Elasticsearch.SearchRescore.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.SearchRescore.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .searchRescore(let value): try Elastic.Elasticsearch.SearchRescore.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.SearchRescore.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts.API.Request.AsyncSearchIndex {
    public enum Knn: Hashable, Sendable, JSON.Coded {
        indirect case knnSearch(Elastic.Elasticsearch.KnnSearch)
        indirect case list([Elastic.Elasticsearch.KnnSearch])
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts.API.Request.AsyncSearchIndex {
    public enum Rescore: Hashable, Sendable, JSON.Coded {
        indirect case searchRescore(Elastic.Elasticsearch.SearchRescore)
        indirect case list([Elastic.Elasticsearch.SearchRescore])
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts.API.Request.DeleteByQueryIndexQuery.Conflicts {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts.API.Request.DeleteByQueryIndexQuery.DefaultOperator {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts.API.Request.DeleteByQueryIndexQuery.SearchType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts.API.Request.DeleteByQueryIndexQuery {
    public enum Conflicts: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case abort
        case proceed
    }
}

extension ElasticElasticsearchContracts.API.Request.DeleteByQueryIndexQuery {
    public enum DefaultOperator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case and
        case and2 = "AND"
        case or
        case or2 = "OR"
    }
}

extension ElasticElasticsearchContracts.API.Request.DeleteByQueryIndexQuery {
    public enum SearchType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queryThenFetch = "query_then_fetch"
        case dfsQueryThenFetch = "dfs_query_then_fetch"
    }
}

extension ElasticElasticsearchContracts.API.Request.UpdateByQueryIndexQuery.Conflicts {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts.API.Request.UpdateByQueryIndexQuery.DefaultOperator {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts.API.Request.UpdateByQueryIndexQuery.SearchType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts.API.Request.UpdateByQueryIndexQuery {
    public enum Conflicts: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case abort
        case proceed
    }
}

extension ElasticElasticsearchContracts.API.Request.UpdateByQueryIndexQuery {
    public enum DefaultOperator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case and
        case and2 = "AND"
        case or
        case or2 = "OR"
    }
}

extension ElasticElasticsearchContracts.API.Request.UpdateByQueryIndexQuery {
    public enum SearchType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queryThenFetch = "query_then_fetch"
        case dfsQueryThenFetch = "dfs_query_then_fetch"
    }
}

extension ElasticElasticsearchContracts.API.Request.UpdateByQueryIndex.Conflicts {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "abort": .abort
            case "proceed": .proceed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .abort: "abort"
        case .proceed: "proceed"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts.API.Request.UpdateByQueryIndex {
    public enum Conflicts: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case abort
        case proceed
        case other(String)
    }
}

extension ElasticElasticsearchContracts.API {
    public typealias AsyncSearch = ElasticElasticsearchContracts1.AsyncSearch
}

extension ElasticElasticsearchContracts.API {
    public typealias Bulk = ElasticElasticsearchContracts1.Bulk
}

extension ElasticElasticsearchContracts.API {
    public typealias Reindex = ElasticElasticsearchContracts1.Reindex
}

extension ElasticElasticsearchContracts.API {
    public typealias Cat = ElasticElasticsearchContracts1.Cat
}

extension ElasticElasticsearchContracts.API {
    public typealias Ccr = ElasticElasticsearchContracts1.Ccr
}

extension ElasticElasticsearchContracts.API {
    public typealias Search = ElasticElasticsearchContracts1.Search
}

extension ElasticElasticsearchContracts.API {
    public typealias Pit = ElasticElasticsearchContracts1.Pit
}

extension ElasticElasticsearchContracts.API {
    public typealias Cluster = ElasticElasticsearchContracts1.Cluster
}

extension ElasticElasticsearchContracts.API {
    public typealias ComponentTemplate = ElasticElasticsearchContracts1.ComponentTemplate
}

extension ElasticElasticsearchContracts.API {
    public typealias Info = ElasticElasticsearchContracts1.Info
}

extension ElasticElasticsearchContracts.API {
    public typealias Remote = ElasticElasticsearchContracts2.Remote
}

extension ElasticElasticsearchContracts.API {
    public typealias Connector = ElasticElasticsearchContracts2.Connector
}

extension ElasticElasticsearchContracts.API {
    public typealias Count = ElasticElasticsearchContracts2.Count
}

extension ElasticElasticsearchContracts.API {
    public typealias Create = ElasticElasticsearchContracts2.Create
}

extension ElasticElasticsearchContracts.API {
    public typealias Dangling = ElasticElasticsearchContracts2.Dangling
}

extension ElasticElasticsearchContracts.API {
    public typealias Doc = ElasticElasticsearchContracts2.Doc
}

extension ElasticElasticsearchContracts.API {
    public typealias DeleteByQuery = ElasticElasticsearchContracts2.DeleteByQuery
}

extension ElasticElasticsearchContracts.API {
    public typealias Scripts = ElasticElasticsearchContracts2.Scripts
}

extension ElasticElasticsearchContracts.API {
    public typealias Encryption = ElasticElasticsearchContracts2.Encryption
}

extension ElasticElasticsearchContracts.API {
    public typealias Enrich = ElasticElasticsearchContracts2.Enrich
}

extension ElasticElasticsearchContracts.API {
    public typealias Eql = ElasticElasticsearchContracts2.Eql
}

extension ElasticElasticsearchContracts.API {
    public typealias Query = ElasticElasticsearchContracts2.Query
}

extension ElasticElasticsearchContracts.API {
    public typealias Source = ElasticElasticsearchContracts2.Source
}

extension ElasticElasticsearchContracts.API {
    public typealias Explain = ElasticElasticsearchContracts2.Explain
}

extension ElasticElasticsearchContracts.API {
    public typealias Features = ElasticElasticsearchContracts2.Features
}

extension ElasticElasticsearchContracts.API {
    public typealias FieldCaps = ElasticElasticsearchContracts2.FieldCaps
}

extension ElasticElasticsearchContracts.API {
    public typealias Fleet = ElasticElasticsearchContracts2.Fleet
}

extension ElasticElasticsearchContracts.API {
    public typealias ScriptContext = ElasticElasticsearchContracts2.ScriptContext
}

extension ElasticElasticsearchContracts.API {
    public typealias ScriptLanguage = ElasticElasticsearchContracts2.ScriptLanguage
}

extension ElasticElasticsearchContracts.API {
    public typealias Graph = ElasticElasticsearchContracts2.Graph
}

extension ElasticElasticsearchContracts.API {
    public typealias HealthReport = ElasticElasticsearchContracts2.HealthReport
}

extension ElasticElasticsearchContracts.API {
    public typealias Ilm = ElasticElasticsearchContracts2.Ilm
}

extension ElasticElasticsearchContracts.API {
    public typealias Block = ElasticElasticsearchContracts3.Block
}

extension ElasticElasticsearchContracts.API {
    public typealias Analyze = ElasticElasticsearchContracts3.Analyze
}

extension ElasticElasticsearchContracts.API {
    public typealias Migration = ElasticElasticsearchContracts3.Migration
}

extension ElasticElasticsearchContracts.API {
    public typealias Cache = ElasticElasticsearchContracts3.Cache
}

extension ElasticElasticsearchContracts.API {
    public typealias Clone = ElasticElasticsearchContracts3.Clone
}

extension ElasticElasticsearchContracts.API {
    public typealias DataStream = ElasticElasticsearchContracts3.DataStream
}

extension ElasticElasticsearchContracts.API {
    public typealias CreateFrom = ElasticElasticsearchContracts3.CreateFrom
}

extension ElasticElasticsearchContracts.API {
    public typealias Alias = ElasticElasticsearchContracts3.Alias
}

extension ElasticElasticsearchContracts.API {
    public typealias Aliases = ElasticElasticsearchContracts3.Aliases
}

extension ElasticElasticsearchContracts.API {
    public typealias IndexTemplate = ElasticElasticsearchContracts3.IndexTemplate
}

extension ElasticElasticsearchContracts.API {
    public typealias Template = ElasticElasticsearchContracts3.Template
}

extension ElasticElasticsearchContracts.API {
    public typealias Downsample = ElasticElasticsearchContracts3.Downsample
}

extension ElasticElasticsearchContracts.API {
    public typealias Lifecycle = ElasticElasticsearchContracts3.Lifecycle
}

extension ElasticElasticsearchContracts.API {
    public typealias FieldUsageStats = ElasticElasticsearchContracts3.FieldUsageStats
}

extension ElasticElasticsearchContracts.API {
    public typealias Flush = ElasticElasticsearchContracts3.Flush
}

extension ElasticElasticsearchContracts.API {
    public typealias Forcemerge = ElasticElasticsearchContracts3.Forcemerge
}

extension ElasticElasticsearchContracts.API {
    public typealias Mapping = ElasticElasticsearchContracts3.Mapping
}

extension ElasticElasticsearchContracts.API {
    public typealias Settings = ElasticElasticsearchContracts3.Settings
}

extension ElasticElasticsearchContracts.API {
    public typealias Recovery = ElasticElasticsearchContracts3.Recovery
}

extension ElasticElasticsearchContracts.API {
    public typealias Refresh = ElasticElasticsearchContracts3.Refresh
}

extension ElasticElasticsearchContracts.API {
    public typealias ReloadSearchAnalyzers = ElasticElasticsearchContracts3.ReloadSearchAnalyzers
}

extension ElasticElasticsearchContracts.API {
    public typealias Resolve = ElasticElasticsearchContracts3.Resolve
}

extension ElasticElasticsearchContracts.API {
    public typealias Rollover = ElasticElasticsearchContracts3.Rollover
}

extension ElasticElasticsearchContracts.API {
    public typealias Segments = ElasticElasticsearchContracts3.Segments
}

extension ElasticElasticsearchContracts.API {
    public typealias ShardStores = ElasticElasticsearchContracts3.ShardStores
}

extension ElasticElasticsearchContracts.API {
    public typealias Shrink = ElasticElasticsearchContracts3.Shrink
}

extension ElasticElasticsearchContracts.API {
    public typealias Split = ElasticElasticsearchContracts3.Split
}

extension ElasticElasticsearchContracts.API {
    public typealias Stats = ElasticElasticsearchContracts3.Stats
}

extension ElasticElasticsearchContracts.API {
    public typealias Validate = ElasticElasticsearchContracts3.Validate
}

extension ElasticElasticsearchContracts.API {
    public typealias Inference = ElasticElasticsearchContracts4.Inference
}

extension ElasticElasticsearchContracts.API {
    public typealias Ingest = ElasticElasticsearchContracts4.Ingest
}

extension ElasticElasticsearchContracts.API {
    public typealias KnnEval = ElasticElasticsearchContracts4.KnnEval
}

extension ElasticElasticsearchContracts.API {
    public typealias License = ElasticElasticsearchContracts4.License
}

extension ElasticElasticsearchContracts.API {
    public typealias Logstash = ElasticElasticsearchContracts4.Logstash
}

extension ElasticElasticsearchContracts.API {
    public typealias Mget = ElasticElasticsearchContracts4.Mget
}

extension ElasticElasticsearchContracts.API {
    public typealias Ml = ElasticElasticsearchContracts5.Ml
}

extension ElasticElasticsearchContracts.API {
    public typealias Msearch = ElasticElasticsearchContracts5.Msearch
}

extension ElasticElasticsearchContracts.API {
    public typealias Mtermvectors = ElasticElasticsearchContracts5.Mtermvectors
}

extension ElasticElasticsearchContracts.API {
    public typealias Nodes = ElasticElasticsearchContracts6.Nodes
}

extension ElasticElasticsearchContracts.API {
    public typealias Prometheus = ElasticElasticsearchContracts6.Prometheus
}

extension ElasticElasticsearchContracts.API {
    public typealias QueryRules = ElasticElasticsearchContracts6.QueryRules
}

extension ElasticElasticsearchContracts.API {
    public typealias RankEval = ElasticElasticsearchContracts6.RankEval
}

extension ElasticElasticsearchContracts.API {
    public typealias Render = ElasticElasticsearchContracts6.Render
}

extension ElasticElasticsearchContracts.API {
    public typealias Rollup = ElasticElasticsearchContracts6.Rollup
}

extension ElasticElasticsearchContracts.API {
    public typealias RollupSearch = ElasticElasticsearchContracts6.RollupSearch
}

extension ElasticElasticsearchContracts.API {
    public typealias Application = ElasticElasticsearchContracts6.Application
}

extension ElasticElasticsearchContracts.API {
    public typealias Mvt = ElasticElasticsearchContracts6.Mvt
}

extension ElasticElasticsearchContracts.API {
    public typealias SearchShards = ElasticElasticsearchContracts6.SearchShards
}

extension ElasticElasticsearchContracts.API {
    public typealias SearchableSnapshots = ElasticElasticsearchContracts6.SearchableSnapshots
}

extension ElasticElasticsearchContracts.API {
    public typealias Snapshot = ElasticElasticsearchContracts6.Snapshot
}

extension ElasticElasticsearchContracts.API {
    public typealias Security = ElasticElasticsearchContracts7.Security
}

extension ElasticElasticsearchContracts.API {
    public typealias Slm = ElasticElasticsearchContracts7.Slm
}

extension ElasticElasticsearchContracts.API {
    public typealias Sql = ElasticElasticsearchContracts7.Sql
}

extension ElasticElasticsearchContracts.API {
    public typealias Ssl = ElasticElasticsearchContracts7.Ssl
}

extension ElasticElasticsearchContracts.API {
    public typealias Streams = ElasticElasticsearchContracts7.Streams
}

extension ElasticElasticsearchContracts.API {
    public typealias Synonyms = ElasticElasticsearchContracts7.Synonyms
}

extension ElasticElasticsearchContracts.API {
    public typealias Tasks = ElasticElasticsearchContracts7.Tasks
}

extension ElasticElasticsearchContracts.API {
    public typealias TermsEnum = ElasticElasticsearchContracts8.TermsEnum
}

extension ElasticElasticsearchContracts.API {
    public typealias Termvectors = ElasticElasticsearchContracts8.Termvectors
}

extension ElasticElasticsearchContracts.API {
    public typealias TextStructure = ElasticElasticsearchContracts8.TextStructure
}

extension ElasticElasticsearchContracts.API {
    public typealias Transform = ElasticElasticsearchContracts8.Transform
}

extension ElasticElasticsearchContracts.API {
    public typealias Update = ElasticElasticsearchContracts8.Update
}

extension ElasticElasticsearchContracts.API {
    public typealias UpdateByQuery = ElasticElasticsearchContracts8.UpdateByQuery
}

extension ElasticElasticsearchContracts.API {
    public typealias Watcher = ElasticElasticsearchContracts8.Watcher
}

extension ElasticElasticsearchContracts.API {
    public typealias Xpack = ElasticElasticsearchContracts8.Xpack
}
