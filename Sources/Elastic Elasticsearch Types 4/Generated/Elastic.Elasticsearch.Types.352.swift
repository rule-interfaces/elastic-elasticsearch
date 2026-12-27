public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsDenseVectorOffHeapStats: Hashable, Sendable, JSON.Coded {
        public var totalSizeBytes: Int64
        public var totalVebSizeBytes: Int64
        public var totalVecSizeBytes: Int64
        public var totalVeqSizeBytes: Int64
        public var totalVexSizeBytes: Int64
        public var totalCenivfSizeBytes: Int64
        public var totalClivfSizeBytes: Int64
        public var totalSize: Elastic.Elasticsearch.ByteSize?
        public var totalVebSize: Elastic.Elasticsearch.ByteSize?
        public var totalVecSize: Elastic.Elasticsearch.ByteSize?
        public var totalVeqSize: Elastic.Elasticsearch.ByteSize?
        public var totalVexSize: Elastic.Elasticsearch.ByteSize?
        public var totalCenivfSize: Elastic.Elasticsearch.ByteSize?
        public var totalClivfSize: Elastic.Elasticsearch.ByteSize?
        public var fielddata: [String: Elastic.Elasticsearch.ClusterStatsDenseVectorFieldOffHeapStats]?

        public init(
            totalSizeBytes: Int64,
            totalVebSizeBytes: Int64,
            totalVecSizeBytes: Int64,
            totalVeqSizeBytes: Int64,
            totalVexSizeBytes: Int64,
            totalCenivfSizeBytes: Int64,
            totalClivfSizeBytes: Int64,
            totalSize: Elastic.Elasticsearch.ByteSize? = nil,
            totalVebSize: Elastic.Elasticsearch.ByteSize? = nil,
            totalVecSize: Elastic.Elasticsearch.ByteSize? = nil,
            totalVeqSize: Elastic.Elasticsearch.ByteSize? = nil,
            totalVexSize: Elastic.Elasticsearch.ByteSize? = nil,
            totalCenivfSize: Elastic.Elasticsearch.ByteSize? = nil,
            totalClivfSize: Elastic.Elasticsearch.ByteSize? = nil,
            fielddata: [String: Elastic.Elasticsearch.ClusterStatsDenseVectorFieldOffHeapStats]? = nil
        ) {
            self.totalSizeBytes = totalSizeBytes
            self.totalVebSizeBytes = totalVebSizeBytes
            self.totalVecSizeBytes = totalVecSizeBytes
            self.totalVeqSizeBytes = totalVeqSizeBytes
            self.totalVexSizeBytes = totalVexSizeBytes
            self.totalCenivfSizeBytes = totalCenivfSizeBytes
            self.totalClivfSizeBytes = totalClivfSizeBytes
            self.totalSize = totalSize
            self.totalVebSize = totalVebSize
            self.totalVecSize = totalVecSize
            self.totalVeqSize = totalVeqSize
            self.totalVexSize = totalVexSize
            self.totalCenivfSize = totalCenivfSize
            self.totalClivfSize = totalClivfSize
            self.fielddata = fielddata
        }
    }
}
