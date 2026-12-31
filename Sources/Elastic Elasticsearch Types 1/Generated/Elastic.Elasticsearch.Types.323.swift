public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisSmartcnAnalyzer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisSmartcnAnalyzer.TypeValue

        public init() {
            self.type = .smartcn
        }

        private init(type: Elastic.Elasticsearch.AnalysisSmartcnAnalyzer.TypeValue) {
            self.type = type
        }
    }
}

extension Elastic.Elasticsearch.AnalysisSmartcnAnalyzer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisSmartcnAnalyzer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case smartcn
    }
}
