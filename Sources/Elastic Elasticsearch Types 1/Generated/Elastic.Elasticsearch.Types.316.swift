public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisCustomAnalyzer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisCustomAnalyzer.TypeValue
        public var tokenizer: String
        public var charFilter: Elastic.Elasticsearch.AnalysisCustomAnalyzer.CharFilter?
        public var filter: Elastic.Elasticsearch.AnalysisCustomAnalyzer.Filter?
        public var positionIncrementGap: Int64?
        public var positionOffsetGap: Int64?

        public init(
            tokenizer: String,
            charFilter: Elastic.Elasticsearch.AnalysisCustomAnalyzer.CharFilter? = nil,
            filter: Elastic.Elasticsearch.AnalysisCustomAnalyzer.Filter? = nil,
            positionIncrementGap: Int64? = nil,
            positionOffsetGap: Int64? = nil
        ) {
            self.tokenizer = tokenizer
            self.charFilter = charFilter
            self.filter = filter
            self.positionIncrementGap = positionIncrementGap
            self.positionOffsetGap = positionOffsetGap
            self.type = .custom
        }

        private init(
            type: Elastic.Elasticsearch.AnalysisCustomAnalyzer.TypeValue,
            tokenizer: String,
            charFilter: Elastic.Elasticsearch.AnalysisCustomAnalyzer.CharFilter?,
            filter: Elastic.Elasticsearch.AnalysisCustomAnalyzer.Filter?,
            positionIncrementGap: Int64?,
            positionOffsetGap: Int64?
        ) {
            self.type = type
            self.tokenizer = tokenizer
            self.charFilter = charFilter
            self.filter = filter
            self.positionIncrementGap = positionIncrementGap
            self.positionOffsetGap = positionOffsetGap
        }
    }
}

extension Elastic.Elasticsearch.AnalysisCustomAnalyzer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisCustomAnalyzer.CharFilter {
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

extension Elastic.Elasticsearch.AnalysisCustomAnalyzer.Filter {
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

extension Elastic.Elasticsearch.AnalysisCustomAnalyzer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}

extension Elastic.Elasticsearch.AnalysisCustomAnalyzer {
    public enum CharFilter: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AnalysisCustomAnalyzer {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
