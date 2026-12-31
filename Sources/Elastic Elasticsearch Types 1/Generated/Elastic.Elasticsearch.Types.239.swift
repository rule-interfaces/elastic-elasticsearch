public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisDecimalDigitTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisDecimalDigitTokenFilter.TypeValue
        public var version: String?

        public init(version: String? = nil) {
            self.version = version
            self.type = .decimalDigit
        }

        private init(type: Elastic.Elasticsearch.AnalysisDecimalDigitTokenFilter.TypeValue, version: String?) {
            self.type = type
            self.version = version
        }
    }
}

extension Elastic.Elasticsearch.AnalysisDecimalDigitTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisDecimalDigitTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case decimalDigit = "decimal_digit"
    }
}
