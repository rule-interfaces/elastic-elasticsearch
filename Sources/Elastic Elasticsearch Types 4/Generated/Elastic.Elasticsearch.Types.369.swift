public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsDenseVectorFieldOffHeapStats: Hashable, Sendable, JSON.Coded {
        public var autoCalibration: [Elastic.Elasticsearch.ClusterStatsOsqDenseVectorAutoCalibration]?
        @Rest
        public var additional: [String: Int64]

        public init(autoCalibration: [Elastic.Elasticsearch.ClusterStatsOsqDenseVectorAutoCalibration]? = nil, additional: [String: Int64] = [:]) {
            self.autoCalibration = autoCalibration
            self.additional = additional
        }
    }
}
