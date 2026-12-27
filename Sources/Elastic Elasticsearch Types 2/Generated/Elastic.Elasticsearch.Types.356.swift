public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingDocValuesConfig: Hashable, Sendable, JSON.Coded {
        public var multiValue: Bool?
        public var nullability: Bool?

        public init(multiValue: Bool? = nil, nullability: Bool? = nil) {
            self.multiValue = multiValue
            self.nullability = nullability
        }
    }
}
