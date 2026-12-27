public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsCCSUsageStats: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var success: Int64
        public var skipped: Int64
        public var took: Elastic.Elasticsearch.ClusterStatsCCSUsageTimeValue
        public var remotesPerSearchMax: Int64
        public var remotesPerSearchAvg: Double
        public var failureReasons: [String: Int64]
        public var features: [String: Int64]
        public var clients: [String: Int64]
        public var clusters: [String: Elastic.Elasticsearch.ClusterStatsCCSUsageClusterStats]
        public var tookMrtTrue: Elastic.Elasticsearch.ClusterStatsCCSUsageTimeValue?
        public var tookMrtFalse: Elastic.Elasticsearch.ClusterStatsCCSUsageTimeValue?

        public init(
            total: Int64,
            success: Int64,
            skipped: Int64,
            took: Elastic.Elasticsearch.ClusterStatsCCSUsageTimeValue,
            remotesPerSearchMax: Int64,
            remotesPerSearchAvg: Double,
            failureReasons: [String: Int64],
            features: [String: Int64],
            clients: [String: Int64],
            clusters: [String: Elastic.Elasticsearch.ClusterStatsCCSUsageClusterStats],
            tookMrtTrue: Elastic.Elasticsearch.ClusterStatsCCSUsageTimeValue? = nil,
            tookMrtFalse: Elastic.Elasticsearch.ClusterStatsCCSUsageTimeValue? = nil
        ) {
            self.total = total
            self.success = success
            self.skipped = skipped
            self.took = took
            self.remotesPerSearchMax = remotesPerSearchMax
            self.remotesPerSearchAvg = remotesPerSearchAvg
            self.failureReasons = failureReasons
            self.features = features
            self.clients = clients
            self.clusters = clusters
            self.tookMrtTrue = tookMrtTrue
            self.tookMrtFalse = tookMrtFalse
        }
    }
}
