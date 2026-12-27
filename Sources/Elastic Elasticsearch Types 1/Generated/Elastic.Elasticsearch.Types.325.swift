public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisLowercaseNormalizer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisLowercaseNormalizer.TypeValue

        public init() {
            self.type = .lowercase
        }

        private init(type: Elastic.Elasticsearch.AnalysisLowercaseNormalizer.TypeValue) {
            self.type = type
        }
    }
}

extension Elastic.Elasticsearch.AnalysisLowercaseNormalizer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisLowercaseNormalizer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lowercase
    }
}
