public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisEdgeNGramTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisEdgeNGramTokenFilter.TypeValue
        public var version: String?
        public var maxGram: Int64?
        public var minGram: Int64?
        public var side: Elastic.Elasticsearch.AnalysisEdgeNGramTokenFilter.Side?
        public var preserveOriginal: Elastic.Elasticsearch.Stringifiedboolean?

        public init(
            version: String? = nil,
            maxGram: Int64? = nil,
            minGram: Int64? = nil,
            side: Elastic.Elasticsearch.AnalysisEdgeNGramTokenFilter.Side? = nil,
            preserveOriginal: Elastic.Elasticsearch.Stringifiedboolean? = nil
        ) {
            self.version = version
            self.maxGram = maxGram
            self.minGram = minGram
            self.side = side
            self.preserveOriginal = preserveOriginal
            self.type = .edgeNgram
        }

        private init(
            type: Elastic.Elasticsearch.AnalysisEdgeNGramTokenFilter.TypeValue,
            version: String?,
            maxGram: Int64?,
            minGram: Int64?,
            side: Elastic.Elasticsearch.AnalysisEdgeNGramTokenFilter.Side?,
            preserveOriginal: Elastic.Elasticsearch.Stringifiedboolean?
        ) {
            self.type = type
            self.version = version
            self.maxGram = maxGram
            self.minGram = minGram
            self.side = side
            self.preserveOriginal = preserveOriginal
        }
    }
}

extension Elastic.Elasticsearch.AnalysisEdgeNGramTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisEdgeNGramTokenFilter.Side {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "front": .front
            case "back": .back
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .front: "front"
        case .back: "back"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AnalysisEdgeNGramTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case edgeNgram = "edge_ngram"
    }
}

extension Elastic.Elasticsearch.AnalysisEdgeNGramTokenFilter {
    public enum Side: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case front
        case back
        case other(String)
    }
}
