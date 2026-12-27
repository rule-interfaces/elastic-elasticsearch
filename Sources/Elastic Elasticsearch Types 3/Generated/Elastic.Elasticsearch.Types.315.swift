public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesStatsMappingStats: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var totalEstimatedOverheadInBytes: Int64
        public var totalSegments: Int64
        public var totalSegmentFields: Int64
        public var averageFieldsPerSegment: Int64
        public var totalEstimatedOverhead: Elastic.Elasticsearch.ByteSize?

        public init(
            totalCount: Int64,
            totalEstimatedOverheadInBytes: Int64,
            totalSegments: Int64,
            totalSegmentFields: Int64,
            averageFieldsPerSegment: Int64,
            totalEstimatedOverhead: Elastic.Elasticsearch.ByteSize? = nil
        ) {
            self.totalCount = totalCount
            self.totalEstimatedOverheadInBytes = totalEstimatedOverheadInBytes
            self.totalSegments = totalSegments
            self.totalSegmentFields = totalSegmentFields
            self.averageFieldsPerSegment = averageFieldsPerSegment
            self.totalEstimatedOverhead = totalEstimatedOverhead
        }
    }
}
