public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsagePhase: Hashable, Sendable, JSON.Coded {
        public var actions: [String]
        public var minAge: Int64

        public init(actions: [String], minAge: Int64) {
            self.actions = actions
            self.minAge = minAge
        }
    }
}
