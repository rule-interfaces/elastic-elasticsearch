import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchSearchRequestBody: Hashable, Sendable, JSON.Coded {
        public var aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]?
        public var collapse: Elastic.Elasticsearch.SearchFieldCollapse?
        public var explain: Bool?
        public var ext: [String: JSON]?
        public var from: Int64?
        public var highlight: Elastic.Elasticsearch.SearchHighlight?
        public var trackTotalHits: Elastic.Elasticsearch.SearchTrackHits?
        public var indicesBoost: [[String: Double]]?
        public var docvalueFields: [Elastic.Elasticsearch.QueryDslFieldAndFormat]?
        public var knn: Elastic.Elasticsearch.SearchSearchRequestBody.Knn?
        public var rank: Elastic.Elasticsearch.RankContainer?
        public var minScore: Double?
        public var postFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var profile: Bool?
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var rescore: Elastic.Elasticsearch.SearchSearchRequestBody.Rescore?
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
            knn: Elastic.Elasticsearch.SearchSearchRequestBody.Knn? = nil,
            rank: Elastic.Elasticsearch.RankContainer? = nil,
            minScore: Double? = nil,
            postFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            profile: Bool? = nil,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            rescore: Elastic.Elasticsearch.SearchSearchRequestBody.Rescore? = nil,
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

extension Elastic.Elasticsearch.SearchSearchRequestBody.Knn {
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

extension Elastic.Elasticsearch.SearchSearchRequestBody.Rescore {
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

extension Elastic.Elasticsearch.SearchSearchRequestBody {
    public enum Knn: Hashable, Sendable, JSON.Coded {
        indirect case knnSearch(Elastic.Elasticsearch.KnnSearch)
        indirect case list([Elastic.Elasticsearch.KnnSearch])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.SearchSearchRequestBody {
    public enum Rescore: Hashable, Sendable, JSON.Coded {
        indirect case searchRescore(Elastic.Elasticsearch.SearchRescore)
        indirect case list([Elastic.Elasticsearch.SearchRescore])
        case other(JSON)
    }
}
