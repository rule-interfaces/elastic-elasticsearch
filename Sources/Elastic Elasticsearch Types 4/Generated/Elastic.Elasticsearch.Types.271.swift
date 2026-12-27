public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesHttpRouteResponses: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var totalSizeInBytes: Int64
        public var handlingTimeHistogram: [Elastic.Elasticsearch.NodesTimeHttpHistogram]
        public var sizeHistogram: [Elastic.Elasticsearch.NodesSizeHttpHistogram]
        public var totalSize: Elastic.Elasticsearch.ByteSize?

        public init(
            count: Int64,
            totalSizeInBytes: Int64,
            handlingTimeHistogram: [Elastic.Elasticsearch.NodesTimeHttpHistogram],
            sizeHistogram: [Elastic.Elasticsearch.NodesSizeHttpHistogram],
            totalSize: Elastic.Elasticsearch.ByteSize? = nil
        ) {
            self.count = count
            self.totalSizeInBytes = totalSizeInBytes
            self.handlingTimeHistogram = handlingTimeHistogram
            self.sizeHistogram = sizeHistogram
            self.totalSize = totalSize
        }
    }
}
