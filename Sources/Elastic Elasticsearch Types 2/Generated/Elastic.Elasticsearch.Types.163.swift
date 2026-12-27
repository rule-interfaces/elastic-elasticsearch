public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlTrainedModelEntities: Hashable, Sendable, JSON.Coded {
        public var className: String
        public var classProbability: Double
        public var entity: String
        public var startPos: Int64
        public var endPos: Int64

        public init(className: String, classProbability: Double, entity: String, startPos: Int64, endPos: Int64) {
            self.className = className
            self.classProbability = classProbability
            self.entity = entity
            self.startPos = startPos
            self.endPos = endPos
        }
    }
}
