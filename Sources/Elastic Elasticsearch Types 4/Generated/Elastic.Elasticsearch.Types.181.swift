public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesSegmentsShardsSegment: Hashable, Sendable, JSON.Coded {
        public var numCommittedSegments: Int64
        public var routing: Elastic.Elasticsearch.IndicesSegmentsShardSegmentRouting
        public var numSearchSegments: Int64
        public var segments: [String: Elastic.Elasticsearch.IndicesSegmentsSegment]

        public init(
            numCommittedSegments: Int64,
            routing: Elastic.Elasticsearch.IndicesSegmentsShardSegmentRouting,
            numSearchSegments: Int64,
            segments: [String: Elastic.Elasticsearch.IndicesSegmentsSegment]
        ) {
            self.numCommittedSegments = numCommittedSegments
            self.routing = routing
            self.numSearchSegments = numSearchSegments
            self.segments = segments
        }
    }
}
