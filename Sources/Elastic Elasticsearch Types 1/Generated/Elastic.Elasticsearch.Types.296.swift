public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisLowercaseTokenizer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisLowercaseTokenizer.TypeValue
        public var version: String?

        public init(version: String? = nil) {
            self.version = version
            self.type = .lowercase
        }

        private init(type: Elastic.Elasticsearch.AnalysisLowercaseTokenizer.TypeValue, version: String?) {
            self.type = type
            self.version = version
        }
    }
}

extension Elastic.Elasticsearch.AnalysisLowercaseTokenizer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisLowercaseTokenizer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lowercase
    }
}
