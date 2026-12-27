public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsInferenceTopClassEntry: Hashable, Sendable, JSON.Coded {
        public var className: Elastic.Elasticsearch.FieldValue
        public var classProbability: Double
        public var classScore: Double

        public init(className: Elastic.Elasticsearch.FieldValue, classProbability: Double, classScore: Double) {
            self.className = className
            self.classProbability = classProbability
            self.classScore = classScore
        }
    }
}
