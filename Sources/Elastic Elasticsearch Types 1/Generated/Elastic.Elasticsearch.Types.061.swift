public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EsqlListQueriesBody: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var node: String
        public var startTimeMillis: Int64
        public var runningTimeNanos: Int64
        public var query: String

        public init(id: Int64, node: String, startTimeMillis: Int64, runningTimeNanos: Int64, query: String) {
            self.id = id
            self.node = node
            self.startTimeMillis = startTimeMillis
            self.runningTimeNanos = runningTimeNanos
            self.query = query
        }
    }
}
