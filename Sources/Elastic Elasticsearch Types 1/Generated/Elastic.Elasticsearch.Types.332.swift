public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesStatsShardCommit: Hashable, Sendable, JSON.Coded {
        public var generation: Int64
        public var id: String
        public var numDocs: Int64
        public var userData: [String: String]

        public init(generation: Int64, id: String, numDocs: Int64, userData: [String: String]) {
            self.generation = generation
            self.id = id
            self.numDocs = numDocs
            self.userData = userData
        }
    }
}
