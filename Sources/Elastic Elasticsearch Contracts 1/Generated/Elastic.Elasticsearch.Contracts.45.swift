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

extension ElasticElasticsearchContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            var scroll: ElasticElasticsearchContracts1.Search.Scroll { get }
            var template: ElasticElasticsearchContracts1.Search.Template { get }
            func get(
                _ query: ElasticElasticsearchContracts1.Search.RequestValues.GetQuery2,
                _ request: ElasticElasticsearchContracts1.Search.RequestValues.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SearchResponseBody
            func callAsFunction(
                _ query: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery2,
                _ request: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SearchResponseBody
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts1.Search.RequestValues.GetIndexQuery,
                _ request: ElasticElasticsearchContracts1.Search.RequestValues.GetIndex
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SearchResponseBody
            func callAsFunction(
                index: String,
                _ query: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndexQuery,
                _ request: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndex
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SearchResponseBody
        }
    }
}

extension ElasticElasticsearchContracts1.Search: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Search.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_search"
        HTTP.Query.form(ElasticElasticsearchContracts1.Search.RequestValues.GetQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts1.Search.RequestValues.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Search.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_search"
        HTTP.Query.form(ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Search.GetIndex: HTTP.Operation {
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
        "_search"
        HTTP.Query.form(ElasticElasticsearchContracts1.Search.RequestValues.GetIndexQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts1.Search.RequestValues.GetIndex.self)
    }
}

extension ElasticElasticsearchContracts1.Search.Index: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_component_template/{}", "_dangling/{}", "_index_template/{}", "_inference/{}", "_scripts/{}", "_snapshot/{}", "_template/{}")
        \.index
        "_search"
        HTTP.Query.form(ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndexQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndex.self)
    }
}

extension ElasticElasticsearchContracts1.Search {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts1.Search.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery2: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var allowPartialSearchResults: Bool?
        public var analyzer: String?
        public var analyzeWildcard: Bool?
        public var batchedReduceSize: Int64?
        public var ccsMinimizeRoundtrips: Bool?
        public var defaultOperator: ElasticElasticsearchContracts1.Search.RequestValues.GetQuery2.DefaultOperator?
        public var df: String?
        public var docvalueFields: Elastic.Elasticsearch.FieldsForm?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var explain: Bool?
        public var ignoreThrottled: Bool?
        public var ignoreUnavailable: Bool?
        public var includeNamedQueriesScore: Bool?
        public var lenient: Bool?
        public var maxConcurrentShardRequests: Int64?
        public var preference: String?
        public var preFilterShardSize: Int64?
        public var requestCache: Bool?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var scroll: String?
        public var searchType: ElasticElasticsearchContracts1.Search.RequestValues.GetQuery2.SearchType?
        public var stats: ElasticElasticsearchContracts1.Search.RequestValues.GetQuery2.Stats?
        public var storedFields: Elastic.Elasticsearch.FieldsForm?
        public var suggestField: String?
        public var suggestMode: ElasticElasticsearchContracts1.Search.RequestValues.GetQuery2.SuggestMode?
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
        @Named("_source_exclude_vectors")
        public var sourceExcludeVectors: Bool?
        @Named("_source_includes")
        public var sourceIncludes: Elastic.Elasticsearch.FieldsForm?
        public var seqNoPrimaryTerm: Bool?
        public var q: String?
        public var size: Int64?
        public var from: Int64?
        public var sort: ElasticElasticsearchContracts1.Search.RequestValues.GetQuery2.Sort?

        @inline(never)
        public init(
            allowNoIndices: Bool? = nil,
            allowPartialSearchResults: Bool? = nil,
            analyzer: String? = nil,
            analyzeWildcard: Bool? = nil,
            batchedReduceSize: Int64? = nil,
            ccsMinimizeRoundtrips: Bool? = nil,
            defaultOperator: ElasticElasticsearchContracts1.Search.RequestValues.GetQuery2.DefaultOperator? = nil,
            df: String? = nil,
            docvalueFields: Elastic.Elasticsearch.FieldsForm? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            explain: Bool? = nil,
            ignoreThrottled: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            includeNamedQueriesScore: Bool? = nil,
            lenient: Bool? = nil,
            maxConcurrentShardRequests: Int64? = nil,
            preference: String? = nil,
            preFilterShardSize: Int64? = nil,
            requestCache: Bool? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            scroll: String? = nil,
            searchType: ElasticElasticsearchContracts1.Search.RequestValues.GetQuery2.SearchType? = nil,
            stats: ElasticElasticsearchContracts1.Search.RequestValues.GetQuery2.Stats? = nil,
            storedFields: Elastic.Elasticsearch.FieldsForm? = nil,
            suggestField: String? = nil,
            suggestMode: ElasticElasticsearchContracts1.Search.RequestValues.GetQuery2.SuggestMode? = nil,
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
            sourceExcludeVectors: Bool? = nil,
            sourceIncludes: Elastic.Elasticsearch.FieldsForm? = nil,
            seqNoPrimaryTerm: Bool? = nil,
            q: String? = nil,
            size: Int64? = nil,
            from: Int64? = nil,
            sort: ElasticElasticsearchContracts1.Search.RequestValues.GetQuery2.Sort? = nil
        ) {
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
            self.includeNamedQueriesScore = includeNamedQueriesScore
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
            self.sourceExcludeVectors = sourceExcludeVectors
            self.sourceIncludes = sourceIncludes
            self.seqNoPrimaryTerm = seqNoPrimaryTerm
            self.q = q
            self.size = size
            self.from = from
            self.sort = sort
        }
    }
}

extension ElasticElasticsearchContracts1.Search.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]?
        public var collapse: Elastic.Elasticsearch.SearchFieldCollapse?
        public var explain: Bool?
        public var ext: [String: JSON]?
        public var from: Int64?
        public var highlight: Elastic.Elasticsearch.SearchHighlight?
        public var trackTotalHits: Elastic.Elasticsearch.SearchTrackHits?
        public var indicesBoost: [[String: Double]]?
        public var docvalueFields: [Elastic.Elasticsearch.QueryDslFieldAndFormat]?
        public var knn: ElasticElasticsearchContracts1.Search.RequestValues.GetQuery.Knn?
        public var rank: Elastic.Elasticsearch.RankContainer?
        public var minScore: Double?
        public var postFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var profile: Bool?
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var rescore: ElasticElasticsearchContracts1.Search.RequestValues.GetQuery.Rescore?
        public var retriever: Elastic.Elasticsearch.RetrieverContainer?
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
            knn: ElasticElasticsearchContracts1.Search.RequestValues.GetQuery.Knn? = nil,
            rank: Elastic.Elasticsearch.RankContainer? = nil,
            minScore: Double? = nil,
            postFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            profile: Bool? = nil,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            rescore: ElasticElasticsearchContracts1.Search.RequestValues.GetQuery.Rescore? = nil,
            retriever: Elastic.Elasticsearch.RetrieverContainer? = nil,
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
            self.rank = rank
            self.minScore = minScore
            self.postFilter = postFilter
            self.profile = profile
            self.query = query
            self.rescore = rescore
            self.retriever = retriever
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

extension ElasticElasticsearchContracts1.Search.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery2: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var allowPartialSearchResults: Bool?
        public var analyzer: String?
        public var analyzeWildcard: Bool?
        public var batchedReduceSize: Int64?
        public var ccsMinimizeRoundtrips: Bool?
        public var defaultOperator: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery2.DefaultOperator?
        public var df: String?
        public var docvalueFields: Elastic.Elasticsearch.FieldsForm?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var explain: Bool?
        public var ignoreThrottled: Bool?
        public var ignoreUnavailable: Bool?
        public var includeNamedQueriesScore: Bool?
        public var lenient: Bool?
        public var maxConcurrentShardRequests: Int64?
        public var preference: String?
        public var preFilterShardSize: Int64?
        public var requestCache: Bool?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var scroll: String?
        public var searchType: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery2.SearchType?
        public var stats: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery2.Stats?
        public var storedFields: Elastic.Elasticsearch.FieldsForm?
        public var suggestField: String?
        public var suggestMode: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery2.SuggestMode?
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
        @Named("_source_exclude_vectors")
        public var sourceExcludeVectors: Bool?
        @Named("_source_includes")
        public var sourceIncludes: Elastic.Elasticsearch.FieldsForm?
        public var seqNoPrimaryTerm: Bool?
        public var q: String?
        public var size: Int64?
        public var from: Int64?
        public var sort: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery2.Sort?

        @inline(never)
        public init(
            allowNoIndices: Bool? = nil,
            allowPartialSearchResults: Bool? = nil,
            analyzer: String? = nil,
            analyzeWildcard: Bool? = nil,
            batchedReduceSize: Int64? = nil,
            ccsMinimizeRoundtrips: Bool? = nil,
            defaultOperator: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery2.DefaultOperator? = nil,
            df: String? = nil,
            docvalueFields: Elastic.Elasticsearch.FieldsForm? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            explain: Bool? = nil,
            ignoreThrottled: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            includeNamedQueriesScore: Bool? = nil,
            lenient: Bool? = nil,
            maxConcurrentShardRequests: Int64? = nil,
            preference: String? = nil,
            preFilterShardSize: Int64? = nil,
            requestCache: Bool? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            scroll: String? = nil,
            searchType: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery2.SearchType? = nil,
            stats: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery2.Stats? = nil,
            storedFields: Elastic.Elasticsearch.FieldsForm? = nil,
            suggestField: String? = nil,
            suggestMode: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery2.SuggestMode? = nil,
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
            sourceExcludeVectors: Bool? = nil,
            sourceIncludes: Elastic.Elasticsearch.FieldsForm? = nil,
            seqNoPrimaryTerm: Bool? = nil,
            q: String? = nil,
            size: Int64? = nil,
            from: Int64? = nil,
            sort: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery2.Sort? = nil
        ) {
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
            self.includeNamedQueriesScore = includeNamedQueriesScore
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
            self.sourceExcludeVectors = sourceExcludeVectors
            self.sourceIncludes = sourceIncludes
            self.seqNoPrimaryTerm = seqNoPrimaryTerm
            self.q = q
            self.size = size
            self.from = from
            self.sort = sort
        }
    }
}

extension ElasticElasticsearchContracts1.Search.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]?
        public var collapse: Elastic.Elasticsearch.SearchFieldCollapse?
        public var explain: Bool?
        public var ext: [String: JSON]?
        public var from: Int64?
        public var highlight: Elastic.Elasticsearch.SearchHighlight?
        public var trackTotalHits: Elastic.Elasticsearch.SearchTrackHits?
        public var indicesBoost: [[String: Double]]?
        public var docvalueFields: [Elastic.Elasticsearch.QueryDslFieldAndFormat]?
        public var knn: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery.Knn?
        public var rank: Elastic.Elasticsearch.RankContainer?
        public var minScore: Double?
        public var postFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var profile: Bool?
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var rescore: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery.Rescore?
        public var retriever: Elastic.Elasticsearch.RetrieverContainer?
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
            knn: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery.Knn? = nil,
            rank: Elastic.Elasticsearch.RankContainer? = nil,
            minScore: Double? = nil,
            postFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            profile: Bool? = nil,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            rescore: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery.Rescore? = nil,
            retriever: Elastic.Elasticsearch.RetrieverContainer? = nil,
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
            self.rank = rank
            self.minScore = minScore
            self.postFilter = postFilter
            self.profile = profile
            self.query = query
            self.rescore = rescore
            self.retriever = retriever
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

extension ElasticElasticsearchContracts1.Search.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var allowPartialSearchResults: Bool?
        public var analyzer: String?
        public var analyzeWildcard: Bool?
        public var batchedReduceSize: Int64?
        public var ccsMinimizeRoundtrips: Bool?
        public var defaultOperator: ElasticElasticsearchContracts1.Search.RequestValues.GetIndexQuery.DefaultOperator?
        public var df: String?
        public var docvalueFields: Elastic.Elasticsearch.FieldsForm?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var explain: Bool?
        public var ignoreThrottled: Bool?
        public var ignoreUnavailable: Bool?
        public var includeNamedQueriesScore: Bool?
        public var lenient: Bool?
        public var maxConcurrentShardRequests: Int64?
        public var preference: String?
        public var preFilterShardSize: Int64?
        public var requestCache: Bool?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var scroll: String?
        public var searchType: ElasticElasticsearchContracts1.Search.RequestValues.GetIndexQuery.SearchType?
        public var stats: ElasticElasticsearchContracts1.Search.RequestValues.GetIndexQuery.Stats?
        public var storedFields: Elastic.Elasticsearch.FieldsForm?
        public var suggestField: String?
        public var suggestMode: ElasticElasticsearchContracts1.Search.RequestValues.GetIndexQuery.SuggestMode?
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
        @Named("_source_exclude_vectors")
        public var sourceExcludeVectors: Bool?
        @Named("_source_includes")
        public var sourceIncludes: Elastic.Elasticsearch.FieldsForm?
        public var seqNoPrimaryTerm: Bool?
        public var q: String?
        public var size: Int64?
        public var from: Int64?
        public var sort: ElasticElasticsearchContracts1.Search.RequestValues.GetIndexQuery.Sort?

        @inline(never)
        public init(
            allowNoIndices: Bool? = nil,
            allowPartialSearchResults: Bool? = nil,
            analyzer: String? = nil,
            analyzeWildcard: Bool? = nil,
            batchedReduceSize: Int64? = nil,
            ccsMinimizeRoundtrips: Bool? = nil,
            defaultOperator: ElasticElasticsearchContracts1.Search.RequestValues.GetIndexQuery.DefaultOperator? = nil,
            df: String? = nil,
            docvalueFields: Elastic.Elasticsearch.FieldsForm? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            explain: Bool? = nil,
            ignoreThrottled: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            includeNamedQueriesScore: Bool? = nil,
            lenient: Bool? = nil,
            maxConcurrentShardRequests: Int64? = nil,
            preference: String? = nil,
            preFilterShardSize: Int64? = nil,
            requestCache: Bool? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            scroll: String? = nil,
            searchType: ElasticElasticsearchContracts1.Search.RequestValues.GetIndexQuery.SearchType? = nil,
            stats: ElasticElasticsearchContracts1.Search.RequestValues.GetIndexQuery.Stats? = nil,
            storedFields: Elastic.Elasticsearch.FieldsForm? = nil,
            suggestField: String? = nil,
            suggestMode: ElasticElasticsearchContracts1.Search.RequestValues.GetIndexQuery.SuggestMode? = nil,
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
            sourceExcludeVectors: Bool? = nil,
            sourceIncludes: Elastic.Elasticsearch.FieldsForm? = nil,
            seqNoPrimaryTerm: Bool? = nil,
            q: String? = nil,
            size: Int64? = nil,
            from: Int64? = nil,
            sort: ElasticElasticsearchContracts1.Search.RequestValues.GetIndexQuery.Sort? = nil
        ) {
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
            self.includeNamedQueriesScore = includeNamedQueriesScore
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
            self.sourceExcludeVectors = sourceExcludeVectors
            self.sourceIncludes = sourceIncludes
            self.seqNoPrimaryTerm = seqNoPrimaryTerm
            self.q = q
            self.size = size
            self.from = from
            self.sort = sort
        }
    }
}

extension ElasticElasticsearchContracts1.Search.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]?
        public var collapse: Elastic.Elasticsearch.SearchFieldCollapse?
        public var explain: Bool?
        public var ext: [String: JSON]?
        public var from: Int64?
        public var highlight: Elastic.Elasticsearch.SearchHighlight?
        public var trackTotalHits: Elastic.Elasticsearch.SearchTrackHits?
        public var indicesBoost: [[String: Double]]?
        public var docvalueFields: [Elastic.Elasticsearch.QueryDslFieldAndFormat]?
        public var knn: ElasticElasticsearchContracts1.Search.RequestValues.GetIndex.Knn?
        public var rank: Elastic.Elasticsearch.RankContainer?
        public var minScore: Double?
        public var postFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var profile: Bool?
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var rescore: ElasticElasticsearchContracts1.Search.RequestValues.GetIndex.Rescore?
        public var retriever: Elastic.Elasticsearch.RetrieverContainer?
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
            knn: ElasticElasticsearchContracts1.Search.RequestValues.GetIndex.Knn? = nil,
            rank: Elastic.Elasticsearch.RankContainer? = nil,
            minScore: Double? = nil,
            postFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            profile: Bool? = nil,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            rescore: ElasticElasticsearchContracts1.Search.RequestValues.GetIndex.Rescore? = nil,
            retriever: Elastic.Elasticsearch.RetrieverContainer? = nil,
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
            self.rank = rank
            self.minScore = minScore
            self.postFilter = postFilter
            self.profile = profile
            self.query = query
            self.rescore = rescore
            self.retriever = retriever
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

extension ElasticElasticsearchContracts1.Search.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var allowPartialSearchResults: Bool?
        public var analyzer: String?
        public var analyzeWildcard: Bool?
        public var batchedReduceSize: Int64?
        public var ccsMinimizeRoundtrips: Bool?
        public var defaultOperator: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndexQuery.DefaultOperator?
        public var df: String?
        public var docvalueFields: Elastic.Elasticsearch.FieldsForm?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var explain: Bool?
        public var ignoreThrottled: Bool?
        public var ignoreUnavailable: Bool?
        public var includeNamedQueriesScore: Bool?
        public var lenient: Bool?
        public var maxConcurrentShardRequests: Int64?
        public var preference: String?
        public var preFilterShardSize: Int64?
        public var requestCache: Bool?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var scroll: String?
        public var searchType: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndexQuery.SearchType?
        public var stats: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndexQuery.Stats?
        public var storedFields: Elastic.Elasticsearch.FieldsForm?
        public var suggestField: String?
        public var suggestMode: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndexQuery.SuggestMode?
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
        @Named("_source_exclude_vectors")
        public var sourceExcludeVectors: Bool?
        @Named("_source_includes")
        public var sourceIncludes: Elastic.Elasticsearch.FieldsForm?
        public var seqNoPrimaryTerm: Bool?
        public var q: String?
        public var size: Int64?
        public var from: Int64?
        public var sort: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndexQuery.Sort?

        @inline(never)
        public init(
            allowNoIndices: Bool? = nil,
            allowPartialSearchResults: Bool? = nil,
            analyzer: String? = nil,
            analyzeWildcard: Bool? = nil,
            batchedReduceSize: Int64? = nil,
            ccsMinimizeRoundtrips: Bool? = nil,
            defaultOperator: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndexQuery.DefaultOperator? = nil,
            df: String? = nil,
            docvalueFields: Elastic.Elasticsearch.FieldsForm? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            explain: Bool? = nil,
            ignoreThrottled: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            includeNamedQueriesScore: Bool? = nil,
            lenient: Bool? = nil,
            maxConcurrentShardRequests: Int64? = nil,
            preference: String? = nil,
            preFilterShardSize: Int64? = nil,
            requestCache: Bool? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            scroll: String? = nil,
            searchType: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndexQuery.SearchType? = nil,
            stats: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndexQuery.Stats? = nil,
            storedFields: Elastic.Elasticsearch.FieldsForm? = nil,
            suggestField: String? = nil,
            suggestMode: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndexQuery.SuggestMode? = nil,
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
            sourceExcludeVectors: Bool? = nil,
            sourceIncludes: Elastic.Elasticsearch.FieldsForm? = nil,
            seqNoPrimaryTerm: Bool? = nil,
            q: String? = nil,
            size: Int64? = nil,
            from: Int64? = nil,
            sort: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndexQuery.Sort? = nil
        ) {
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
            self.includeNamedQueriesScore = includeNamedQueriesScore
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
            self.sourceExcludeVectors = sourceExcludeVectors
            self.sourceIncludes = sourceIncludes
            self.seqNoPrimaryTerm = seqNoPrimaryTerm
            self.q = q
            self.size = size
            self.from = from
            self.sort = sort
        }
    }
}

extension ElasticElasticsearchContracts1.Search.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionIndex: Hashable, Sendable, JSON.Coded {
        public var aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]?
        public var collapse: Elastic.Elasticsearch.SearchFieldCollapse?
        public var explain: Bool?
        public var ext: [String: JSON]?
        public var from: Int64?
        public var highlight: Elastic.Elasticsearch.SearchHighlight?
        public var trackTotalHits: Elastic.Elasticsearch.SearchTrackHits?
        public var indicesBoost: [[String: Double]]?
        public var docvalueFields: [Elastic.Elasticsearch.QueryDslFieldAndFormat]?
        public var knn: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndex.Knn?
        public var rank: Elastic.Elasticsearch.RankContainer?
        public var minScore: Double?
        public var postFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var profile: Bool?
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var rescore: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndex.Rescore?
        public var retriever: Elastic.Elasticsearch.RetrieverContainer?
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
            knn: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndex.Knn? = nil,
            rank: Elastic.Elasticsearch.RankContainer? = nil,
            minScore: Double? = nil,
            postFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            profile: Bool? = nil,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            rescore: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndex.Rescore? = nil,
            retriever: Elastic.Elasticsearch.RetrieverContainer? = nil,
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
            self.rank = rank
            self.minScore = minScore
            self.postFilter = postFilter
            self.profile = profile
            self.query = query
            self.rescore = rescore
            self.retriever = retriever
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

extension ElasticElasticsearchContracts1.Search.RequestValues.GetQuery2.DefaultOperator {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.GetQuery2.SearchType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.GetQuery2.Stats {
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

extension ElasticElasticsearchContracts1.Search.RequestValues.GetQuery2.SuggestMode {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.GetQuery2.Sort {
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

extension ElasticElasticsearchContracts1.Search.RequestValues.GetQuery2 {
    public enum DefaultOperator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case and
        case and2 = "AND"
        case or
        case or2 = "OR"
    }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.GetQuery2 {
    public enum SearchType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queryThenFetch = "query_then_fetch"
        case dfsQueryThenFetch = "dfs_query_then_fetch"
    }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.GetQuery2 {
    public indirect enum Stats: Hashable, Sendable, Form.Coded {
        case list([String])
        case text(String)
    }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.GetQuery2 {
    public enum SuggestMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case missing
        case popular
        case always
    }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.GetQuery2 {
    public indirect enum Sort: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.GetQuery.Knn {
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

extension ElasticElasticsearchContracts1.Search.RequestValues.GetQuery.Rescore {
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

extension ElasticElasticsearchContracts1.Search.RequestValues.GetQuery {
    public enum Knn: Hashable, Sendable, JSON.Coded {
        indirect case knnSearch(Elastic.Elasticsearch.KnnSearch)
        indirect case list([Elastic.Elasticsearch.KnnSearch])
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.GetQuery {
    public enum Rescore: Hashable, Sendable, JSON.Coded {
        indirect case searchRescore(Elastic.Elasticsearch.SearchRescore)
        indirect case list([Elastic.Elasticsearch.SearchRescore])
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery2.DefaultOperator {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery2.SearchType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery2.Stats {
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

extension ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery2.SuggestMode {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery2.Sort {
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

extension ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery2 {
    public enum DefaultOperator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case and
        case and2 = "AND"
        case or
        case or2 = "OR"
    }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery2 {
    public enum SearchType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queryThenFetch = "query_then_fetch"
        case dfsQueryThenFetch = "dfs_query_then_fetch"
    }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery2 {
    public indirect enum Stats: Hashable, Sendable, Form.Coded {
        case list([String])
        case text(String)
    }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery2 {
    public enum SuggestMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case missing
        case popular
        case always
    }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery2 {
    public indirect enum Sort: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery.Knn {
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

extension ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery.Rescore {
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

extension ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery {
    public enum Knn: Hashable, Sendable, JSON.Coded {
        indirect case knnSearch(Elastic.Elasticsearch.KnnSearch)
        indirect case list([Elastic.Elasticsearch.KnnSearch])
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery {
    public enum Rescore: Hashable, Sendable, JSON.Coded {
        indirect case searchRescore(Elastic.Elasticsearch.SearchRescore)
        indirect case list([Elastic.Elasticsearch.SearchRescore])
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.GetIndexQuery.DefaultOperator {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.GetIndexQuery.SearchType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.GetIndexQuery.Stats {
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

extension ElasticElasticsearchContracts1.Search.RequestValues.GetIndexQuery.SuggestMode {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.GetIndexQuery.Sort {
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

extension ElasticElasticsearchContracts1.Search.RequestValues.GetIndexQuery {
    public enum DefaultOperator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case and
        case and2 = "AND"
        case or
        case or2 = "OR"
    }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.GetIndexQuery {
    public enum SearchType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queryThenFetch = "query_then_fetch"
        case dfsQueryThenFetch = "dfs_query_then_fetch"
    }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.GetIndexQuery {
    public indirect enum Stats: Hashable, Sendable, Form.Coded {
        case list([String])
        case text(String)
    }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.GetIndexQuery {
    public enum SuggestMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case missing
        case popular
        case always
    }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.GetIndexQuery {
    public indirect enum Sort: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.GetIndex.Knn {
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

extension ElasticElasticsearchContracts1.Search.RequestValues.GetIndex.Rescore {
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

extension ElasticElasticsearchContracts1.Search.RequestValues.GetIndex {
    public enum Knn: Hashable, Sendable, JSON.Coded {
        indirect case knnSearch(Elastic.Elasticsearch.KnnSearch)
        indirect case list([Elastic.Elasticsearch.KnnSearch])
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.GetIndex {
    public enum Rescore: Hashable, Sendable, JSON.Coded {
        indirect case searchRescore(Elastic.Elasticsearch.SearchRescore)
        indirect case list([Elastic.Elasticsearch.SearchRescore])
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndexQuery.DefaultOperator {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndexQuery.SearchType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndexQuery.Stats {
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

extension ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndexQuery.SuggestMode {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndexQuery.Sort {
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

extension ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndexQuery {
    public enum DefaultOperator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case and
        case and2 = "AND"
        case or
        case or2 = "OR"
    }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndexQuery {
    public enum SearchType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queryThenFetch = "query_then_fetch"
        case dfsQueryThenFetch = "dfs_query_then_fetch"
    }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndexQuery {
    public indirect enum Stats: Hashable, Sendable, Form.Coded {
        case list([String])
        case text(String)
    }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndexQuery {
    public enum SuggestMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case missing
        case popular
        case always
    }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndexQuery {
    public indirect enum Sort: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndex.Knn {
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

extension ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndex.Rescore {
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

extension ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndex {
    public enum Knn: Hashable, Sendable, JSON.Coded {
        indirect case knnSearch(Elastic.Elasticsearch.KnnSearch)
        indirect case list([Elastic.Elasticsearch.KnnSearch])
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndex {
    public enum Rescore: Hashable, Sendable, JSON.Coded {
        indirect case searchRescore(Elastic.Elasticsearch.SearchRescore)
        indirect case list([Elastic.Elasticsearch.SearchRescore])
        case other(JSON)
    }
}
