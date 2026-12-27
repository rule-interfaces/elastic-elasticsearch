public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsTermsPartition: Hashable, Sendable, JSON.Coded {
        public var numPartitions: Int64
        public var partition: Int64

        public init(numPartitions: Int64, partition: Int64) {
            self.numPartitions = numPartitions
            self.partition = partition
        }
    }
}
