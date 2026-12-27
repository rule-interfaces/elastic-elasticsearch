public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchPhraseSuggester: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var analyzer: String?
        public var size: Int64?
        public var collate: Elastic.Elasticsearch.SearchPhraseSuggestCollate?
        public var confidence: Double?
        public var directGenerator: [Elastic.Elasticsearch.SearchDirectGenerator]?
        public var forceUnigrams: Bool?
        public var gramSize: Int64?
        public var highlight: Elastic.Elasticsearch.SearchPhraseSuggestHighlight?
        public var maxErrors: Double?
        public var realWordErrorLikelihood: Double?
        public var separator: String?
        public var shardSize: Int64?
        public var smoothing: Elastic.Elasticsearch.SearchSmoothingModelContainer?
        public var tokenLimit: Int64?

        public init(
            field: String,
            analyzer: String? = nil,
            size: Int64? = nil,
            collate: Elastic.Elasticsearch.SearchPhraseSuggestCollate? = nil,
            confidence: Double? = nil,
            directGenerator: [Elastic.Elasticsearch.SearchDirectGenerator]? = nil,
            forceUnigrams: Bool? = nil,
            gramSize: Int64? = nil,
            highlight: Elastic.Elasticsearch.SearchPhraseSuggestHighlight? = nil,
            maxErrors: Double? = nil,
            realWordErrorLikelihood: Double? = nil,
            separator: String? = nil,
            shardSize: Int64? = nil,
            smoothing: Elastic.Elasticsearch.SearchSmoothingModelContainer? = nil,
            tokenLimit: Int64? = nil
        ) {
            self.field = field
            self.analyzer = analyzer
            self.size = size
            self.collate = collate
            self.confidence = confidence
            self.directGenerator = directGenerator
            self.forceUnigrams = forceUnigrams
            self.gramSize = gramSize
            self.highlight = highlight
            self.maxErrors = maxErrors
            self.realWordErrorLikelihood = realWordErrorLikelihood
            self.separator = separator
            self.shardSize = shardSize
            self.smoothing = smoothing
            self.tokenLimit = tokenLimit
        }
    }
}
