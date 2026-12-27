public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsDenseVectorStats: Hashable, Sendable, JSON.Coded {
        public var valueCount: Int64
        public var offHeap: Elastic.Elasticsearch.ClusterStatsDenseVectorOffHeapStats?

        public init(valueCount: Int64, offHeap: Elastic.Elasticsearch.ClusterStatsDenseVectorOffHeapStats? = nil) {
            self.valueCount = valueCount
            self.offHeap = offHeap
        }
    }
}
