public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeInfoAggregation: Hashable, Sendable, JSON.Coded {
        public var types: [String]

        public init(types: [String]) {
            self.types = types
        }
    }
}
