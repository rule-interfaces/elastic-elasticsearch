public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesFielddataFrequencyFilter: Hashable, Sendable, JSON.Coded {
        public var max: Double
        public var min: Double
        public var minSegmentSize: Int64

        public init(max: Double, min: Double, minSegmentSize: Int64) {
            self.max = max
            self.min = min
            self.minSegmentSize = minSegmentSize
        }
    }
}
