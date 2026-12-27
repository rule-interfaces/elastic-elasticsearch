public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GraphConnection: Hashable, Sendable, JSON.Coded {
        public var docCount: Int64
        public var source: Int64
        public var target: Int64
        public var weight: Double

        public init(docCount: Int64, source: Int64, target: Int64, weight: Double) {
            self.docCount = docCount
            self.source = source
            self.target = target
            self.weight = weight
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GraphVertex: Hashable, Sendable, JSON.Coded {
        public var depth: Int64
        public var field: String
        public var term: String
        public var weight: Double

        public init(depth: Int64, field: String, term: String, weight: Double) {
            self.depth = depth
            self.field = field
            self.term = term
            self.weight = weight
        }
    }
}
