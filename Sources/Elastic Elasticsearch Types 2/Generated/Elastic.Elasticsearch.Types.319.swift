public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherTimeOfMonth: Hashable, Sendable, JSON.Coded {
        public var at: [String]
        public var on: [Int64]

        public init(at: [String], on: [Int64]) {
            self.at = at
            self.on = on
        }
    }
}
