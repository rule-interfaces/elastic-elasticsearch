public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisPolishAnalyzer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisPolishAnalyzer.TypeValue

        public init() {
            self.type = .polish
        }

        private init(type: Elastic.Elasticsearch.AnalysisPolishAnalyzer.TypeValue) {
            self.type = type
        }
    }
}

extension Elastic.Elasticsearch.AnalysisPolishAnalyzer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisPolishAnalyzer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case polish
    }
}
