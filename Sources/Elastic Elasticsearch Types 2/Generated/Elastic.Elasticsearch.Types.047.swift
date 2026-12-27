public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlModelPlotConfig: Hashable, Sendable, JSON.Coded {
        public var annotationsEnabled: Bool?
        public var enabled: Bool?
        public var terms: String?

        public init(annotationsEnabled: Bool? = nil, enabled: Bool? = nil, terms: String? = nil) {
            self.annotationsEnabled = annotationsEnabled
            self.enabled = enabled
            self.terms = terms
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlAnalysisMemoryLimit: Hashable, Sendable, JSON.Coded {
        public var modelMemoryLimit: String

        public init(modelMemoryLimit: String) {
            self.modelMemoryLimit = modelMemoryLimit
        }
    }
}
