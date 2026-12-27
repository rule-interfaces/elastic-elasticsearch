public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDataframeEvaluationClassificationMetricsAucRoc: Hashable, Sendable, JSON.Coded {
        public var className: String?
        public var includeCurve: Bool?

        public init(className: String? = nil, includeCurve: Bool? = nil) {
            self.className = className
            self.includeCurve = includeCurve
        }
    }
}
