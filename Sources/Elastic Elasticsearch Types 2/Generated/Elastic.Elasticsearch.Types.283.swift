public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlHyperparameter: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var supplied: Bool
        public var value: Double
        public var absoluteImportance: Double?
        public var relativeImportance: Double?

        public init(name: String, supplied: Bool, value: Double, absoluteImportance: Double? = nil, relativeImportance: Double? = nil) {
            self.name = name
            self.supplied = supplied
            self.value = value
            self.absoluteImportance = absoluteImportance
            self.relativeImportance = relativeImportance
        }
    }
}
