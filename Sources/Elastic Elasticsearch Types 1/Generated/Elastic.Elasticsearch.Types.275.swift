public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisSynonymGraphTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisSynonymGraphTokenFilter.TypeValue
        public var version: String?
        public var expand: Bool?
        public var format: Elastic.Elasticsearch.AnalysisSynonymGraphTokenFilter.Format?
        public var lenient: Bool?
        public var synonyms: [String]?
        public var synonymsPath: String?
        public var synonymsSet: Elastic.Elasticsearch.AnalysisSynonymGraphTokenFilter.SynonymsSet?
        public var tokenizer: String?
        public var updateable: Bool?

        public init(
            version: String? = nil,
            expand: Bool? = nil,
            format: Elastic.Elasticsearch.AnalysisSynonymGraphTokenFilter.Format? = nil,
            lenient: Bool? = nil,
            synonyms: [String]? = nil,
            synonymsPath: String? = nil,
            synonymsSet: Elastic.Elasticsearch.AnalysisSynonymGraphTokenFilter.SynonymsSet? = nil,
            tokenizer: String? = nil,
            updateable: Bool? = nil
        ) {
            self.version = version
            self.expand = expand
            self.format = format
            self.lenient = lenient
            self.synonyms = synonyms
            self.synonymsPath = synonymsPath
            self.synonymsSet = synonymsSet
            self.tokenizer = tokenizer
            self.updateable = updateable
            self.type = .synonymGraph
        }

        private init(
            type: Elastic.Elasticsearch.AnalysisSynonymGraphTokenFilter.TypeValue,
            version: String?,
            expand: Bool?,
            format: Elastic.Elasticsearch.AnalysisSynonymGraphTokenFilter.Format?,
            lenient: Bool?,
            synonyms: [String]?,
            synonymsPath: String?,
            synonymsSet: Elastic.Elasticsearch.AnalysisSynonymGraphTokenFilter.SynonymsSet?,
            tokenizer: String?,
            updateable: Bool?
        ) {
            self.type = type
            self.version = version
            self.expand = expand
            self.format = format
            self.lenient = lenient
            self.synonyms = synonyms
            self.synonymsPath = synonymsPath
            self.synonymsSet = synonymsSet
            self.tokenizer = tokenizer
            self.updateable = updateable
        }
    }
}

extension Elastic.Elasticsearch.AnalysisSynonymGraphTokenFilter.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "solr": .solr
            case "wordnet": .wordnet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .solr: "solr"
        case .wordnet: "wordnet"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AnalysisSynonymGraphTokenFilter.SynonymsSet {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AnalysisSynonymGraphTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisSynonymGraphTokenFilter {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case solr
        case wordnet
        case other(String)
    }
}

extension Elastic.Elasticsearch.AnalysisSynonymGraphTokenFilter {
    public enum SynonymsSet: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AnalysisSynonymGraphTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case synonymGraph = "synonym_graph"
    }
}
