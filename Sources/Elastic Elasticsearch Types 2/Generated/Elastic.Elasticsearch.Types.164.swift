public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlTopClassEntry: Hashable, Sendable, JSON.Coded {
        public var className: String
        public var classProbability: Double
        public var classScore: Double

        public init(className: String, classProbability: Double, classScore: Double) {
            self.className = className
            self.classProbability = classProbability
            self.classScore = classScore
        }
    }
}
