public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesSegmentsShardSegmentRouting: Hashable, Sendable, JSON.Coded {
        public var node: String
        public var primary: Bool
        public var state: String
        public var relocatingNode: String?

        public init(node: String, primary: Bool, state: String, relocatingNode: String? = nil) {
            self.node = node
            self.primary = primary
            self.state = state
            self.relocatingNode = relocatingNode
        }
    }
}
