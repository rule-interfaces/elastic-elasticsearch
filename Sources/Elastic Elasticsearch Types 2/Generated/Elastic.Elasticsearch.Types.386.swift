public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesPublishedClusterStates: Hashable, Sendable, JSON.Coded {
        public var fullStates: Int64?
        public var incompatibleDiffs: Int64?
        public var compatibleDiffs: Int64?

        public init(fullStates: Int64? = nil, incompatibleDiffs: Int64? = nil, compatibleDiffs: Int64? = nil) {
            self.fullStates = fullStates
            self.incompatibleDiffs = incompatibleDiffs
            self.compatibleDiffs = compatibleDiffs
        }
    }
}
