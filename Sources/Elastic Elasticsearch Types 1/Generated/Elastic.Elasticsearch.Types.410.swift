public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesSegmentsOsqSegmentAutoCalibrationParameters: Hashable, Sendable, JSON.Coded {
        public var bits: Int64
        public var queryBits: Int64
        public var precondition: Bool
        public var oversample: Double

        public init(bits: Int64, queryBits: Int64, precondition: Bool, oversample: Double) {
            self.bits = bits
            self.queryBits = queryBits
            self.precondition = precondition
            self.oversample = oversample
        }
    }
}
