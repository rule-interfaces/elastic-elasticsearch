public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformDestinationAlias: Hashable, Sendable, JSON.Coded {
        public var alias: String
        public var moveOnCreation: Bool?

        public init(alias: String, moveOnCreation: Bool? = nil) {
            self.alias = alias
            self.moveOnCreation = moveOnCreation
        }
    }
}
