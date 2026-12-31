import Coder_Macros
public import Elastic_Elasticsearch_Types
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

extension ElasticElasticsearchContracts2.Fleet {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FleetSearch: FleetSearch.Interface, Sendable {
        public protocol Interface {
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.GetQuery,
                _ request: ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.Get
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Fleet.FleetSearch.Reply.Get
            func callAsFunction(
                index: String,
                _ query: ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Fleet.FleetSearch.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts2.Fleet.FleetSearch: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Fleet.FleetSearch.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_inference/{}/{}", "_nodes/{}/{}", "_snapshot/{}/{}", "_synonyms/{}/{}")
        \.index
        "_fleet/_fleet_search"
        HTTP.Query.form(ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.GetQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.Get.self)
    }
}

extension ElasticElasticsearchContracts2.Fleet.FleetSearch.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_create_from/{}/{}", "_inference/{}/{}", "_scripts/{}/{}", "_snapshot/{}/{}")
        \.index
        "_fleet/_fleet_search"
        HTTP.Query.form(ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts2.Fleet.FleetSearch {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var analyzer: String?
        public var analyzeWildcard: Bool?
        public var batchedReduceSize: Int64?
        public var ccsMinimizeRoundtrips: Bool?
        public var defaultOperator: ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.GetQuery.DefaultOperator?
        public var df: String?
        public var docvalueFields: Elastic.Elasticsearch.FieldsForm?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var explain: Bool?
        public var ignoreThrottled: Bool?
        public var ignoreUnavailable: Bool?
        public var lenient: Bool?
        public var maxConcurrentShardRequests: Int64?
        public var preference: String?
        public var preFilterShardSize: Int64?
        public var requestCache: Bool?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var scroll: String?
        public var searchType: ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.GetQuery.SearchType?
        public var stats: [String]?
        public var storedFields: Elastic.Elasticsearch.FieldsForm?
        public var suggestField: String?
        public var suggestMode: ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.GetQuery.SuggestMode?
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
        public var sort: ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.GetQuery.Sort?
        public var waitForCheckpoints: [Int64]?
        public var waitForCheckpointsTimeout: String?
        public var allowPartialSearchResults: Bool?

        @inline(never)
        public init(
            allowNoIndices: Bool? = nil,
            analyzer: String? = nil,
            analyzeWildcard: Bool? = nil,
            batchedReduceSize: Int64? = nil,
            ccsMinimizeRoundtrips: Bool? = nil,
            defaultOperator: ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.GetQuery.DefaultOperator? = nil,
            df: String? = nil,
            docvalueFields: Elastic.Elasticsearch.FieldsForm? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            explain: Bool? = nil,
            ignoreThrottled: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            lenient: Bool? = nil,
            maxConcurrentShardRequests: Int64? = nil,
            preference: String? = nil,
            preFilterShardSize: Int64? = nil,
            requestCache: Bool? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            scroll: String? = nil,
            searchType: ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.GetQuery.SearchType? = nil,
            stats: [String]? = nil,
            storedFields: Elastic.Elasticsearch.FieldsForm? = nil,
            suggestField: String? = nil,
            suggestMode: ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.GetQuery.SuggestMode? = nil,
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
            sort: ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.GetQuery.Sort? = nil,
            waitForCheckpoints: [Int64]? = nil,
            waitForCheckpointsTimeout: String? = nil,
            allowPartialSearchResults: Bool? = nil
        ) {
            self.allowNoIndices = allowNoIndices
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
            self.preFilterShardSize = preFilterShardSize
            self.requestCache = requestCache
            self.routing = routing
            self.scroll = scroll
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
            self.waitForCheckpoints = waitForCheckpoints
            self.waitForCheckpointsTimeout = waitForCheckpointsTimeout
            self.allowPartialSearchResults = allowPartialSearchResults
        }
    }
}

extension ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]?
        public var collapse: Elastic.Elasticsearch.SearchFieldCollapse?
        public var explain: Bool?
        public var ext: [String: JSON]?
        public var from: Int64?
        public var highlight: Elastic.Elasticsearch.SearchHighlight?
        public var trackTotalHits: Elastic.Elasticsearch.SearchTrackHits?
        public var indicesBoost: [[String: Double]]?
        public var docvalueFields: [Elastic.Elasticsearch.QueryDslFieldAndFormat]?
        public var minScore: Double?
        public var postFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var profile: Bool?
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var rescore: ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.Get.Rescore?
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
            minScore: Double? = nil,
            postFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            profile: Bool? = nil,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            rescore: ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.Get.Rescore? = nil,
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

extension ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var analyzer: String?
        public var analyzeWildcard: Bool?
        public var batchedReduceSize: Int64?
        public var ccsMinimizeRoundtrips: Bool?
        public var defaultOperator: ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.CallAsFunctionQuery.DefaultOperator?
        public var df: String?
        public var docvalueFields: Elastic.Elasticsearch.FieldsForm?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var explain: Bool?
        public var ignoreThrottled: Bool?
        public var ignoreUnavailable: Bool?
        public var lenient: Bool?
        public var maxConcurrentShardRequests: Int64?
        public var preference: String?
        public var preFilterShardSize: Int64?
        public var requestCache: Bool?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var scroll: String?
        public var searchType: ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.CallAsFunctionQuery.SearchType?
        public var stats: [String]?
        public var storedFields: Elastic.Elasticsearch.FieldsForm?
        public var suggestField: String?
        public var suggestMode: ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.CallAsFunctionQuery.SuggestMode?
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
        public var sort: ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.CallAsFunctionQuery.Sort?
        public var waitForCheckpoints: [Int64]?
        public var waitForCheckpointsTimeout: String?
        public var allowPartialSearchResults: Bool?

        @inline(never)
        public init(
            allowNoIndices: Bool? = nil,
            analyzer: String? = nil,
            analyzeWildcard: Bool? = nil,
            batchedReduceSize: Int64? = nil,
            ccsMinimizeRoundtrips: Bool? = nil,
            defaultOperator: ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.CallAsFunctionQuery.DefaultOperator? = nil,
            df: String? = nil,
            docvalueFields: Elastic.Elasticsearch.FieldsForm? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            explain: Bool? = nil,
            ignoreThrottled: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            lenient: Bool? = nil,
            maxConcurrentShardRequests: Int64? = nil,
            preference: String? = nil,
            preFilterShardSize: Int64? = nil,
            requestCache: Bool? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            scroll: String? = nil,
            searchType: ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.CallAsFunctionQuery.SearchType? = nil,
            stats: [String]? = nil,
            storedFields: Elastic.Elasticsearch.FieldsForm? = nil,
            suggestField: String? = nil,
            suggestMode: ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.CallAsFunctionQuery.SuggestMode? = nil,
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
            sort: ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.CallAsFunctionQuery.Sort? = nil,
            waitForCheckpoints: [Int64]? = nil,
            waitForCheckpointsTimeout: String? = nil,
            allowPartialSearchResults: Bool? = nil
        ) {
            self.allowNoIndices = allowNoIndices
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
            self.preFilterShardSize = preFilterShardSize
            self.requestCache = requestCache
            self.routing = routing
            self.scroll = scroll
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
            self.waitForCheckpoints = waitForCheckpoints
            self.waitForCheckpointsTimeout = waitForCheckpointsTimeout
            self.allowPartialSearchResults = allowPartialSearchResults
        }
    }
}

extension ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]?
        public var collapse: Elastic.Elasticsearch.SearchFieldCollapse?
        public var explain: Bool?
        public var ext: [String: JSON]?
        public var from: Int64?
        public var highlight: Elastic.Elasticsearch.SearchHighlight?
        public var trackTotalHits: Elastic.Elasticsearch.SearchTrackHits?
        public var indicesBoost: [[String: Double]]?
        public var docvalueFields: [Elastic.Elasticsearch.QueryDslFieldAndFormat]?
        public var minScore: Double?
        public var postFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var profile: Bool?
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var rescore: ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.CallAsFunction.Rescore?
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
            minScore: Double? = nil,
            postFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            profile: Bool? = nil,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            rescore: ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.CallAsFunction.Rescore? = nil,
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

extension ElasticElasticsearchContracts2.Fleet.FleetSearch {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.Fleet.FleetSearch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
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

extension ElasticElasticsearchContracts2.Fleet.FleetSearch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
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

extension ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.GetQuery.DefaultOperator {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.GetQuery.SearchType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.GetQuery.SuggestMode {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.GetQuery.Sort {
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

extension ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.GetQuery {
    public enum DefaultOperator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case and
        case and2 = "AND"
        case or
        case or2 = "OR"
    }
}

extension ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.GetQuery {
    public enum SearchType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queryThenFetch = "query_then_fetch"
        case dfsQueryThenFetch = "dfs_query_then_fetch"
    }
}

extension ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.GetQuery {
    public enum SuggestMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case missing
        case popular
        case always
    }
}

extension ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.GetQuery {
    public indirect enum Sort: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.Get.Rescore {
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

extension ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.Get {
    public enum Rescore: Hashable, Sendable, JSON.Coded {
        indirect case searchRescore(Elastic.Elasticsearch.SearchRescore)
        indirect case list([Elastic.Elasticsearch.SearchRescore])
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.CallAsFunctionQuery.DefaultOperator {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.CallAsFunctionQuery.SearchType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.CallAsFunctionQuery.SuggestMode {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.CallAsFunctionQuery.Sort {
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

extension ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.CallAsFunctionQuery {
    public enum DefaultOperator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case and
        case and2 = "AND"
        case or
        case or2 = "OR"
    }
}

extension ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.CallAsFunctionQuery {
    public enum SearchType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queryThenFetch = "query_then_fetch"
        case dfsQueryThenFetch = "dfs_query_then_fetch"
    }
}

extension ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.CallAsFunctionQuery {
    public enum SuggestMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case missing
        case popular
        case always
    }
}

extension ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.CallAsFunctionQuery {
    public indirect enum Sort: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.CallAsFunction.Rescore {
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

extension ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.CallAsFunction {
    public enum Rescore: Hashable, Sendable, JSON.Coded {
        indirect case searchRescore(Elastic.Elasticsearch.SearchRescore)
        indirect case list([Elastic.Elasticsearch.SearchRescore])
        case other(JSON)
    }
}
