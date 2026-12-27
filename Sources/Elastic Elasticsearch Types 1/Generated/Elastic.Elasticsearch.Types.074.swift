public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesGetDataLifecycleStatsDataStreamStats: Hashable, Sendable, JSON.Coded {
        public var backingIndicesInError: Int64
        public var backingIndicesInTotal: Int64
        public var name: String

        public init(backingIndicesInError: Int64, backingIndicesInTotal: Int64, name: String) {
            self.backingIndicesInError = backingIndicesInError
            self.backingIndicesInTotal = backingIndicesInTotal
            self.name = name
        }
    }
}
