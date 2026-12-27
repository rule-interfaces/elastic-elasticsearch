public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlmInProgress: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var startTimeMillis: Int64
        public var state: String
        public var uuid: String

        public init(name: String, startTimeMillis: Int64, state: String, uuid: String) {
            self.name = name
            self.startTimeMillis = startTimeMillis
            self.state = state
            self.uuid = uuid
        }
    }
}
