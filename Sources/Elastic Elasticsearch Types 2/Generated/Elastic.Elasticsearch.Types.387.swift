public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeInfoOSCPU: Hashable, Sendable, JSON.Coded {
        public var cacheSize: String
        public var cacheSizeInBytes: Int64
        public var coresPerSocket: Int64
        public var mhz: Int64
        public var model: String
        public var totalCores: Int64
        public var totalSockets: Int64
        public var vendor: String

        public init(cacheSize: String, cacheSizeInBytes: Int64, coresPerSocket: Int64, mhz: Int64, model: String, totalCores: Int64, totalSockets: Int64, vendor: String) {
            self.cacheSize = cacheSize
            self.cacheSizeInBytes = cacheSizeInBytes
            self.coresPerSocket = coresPerSocket
            self.mhz = mhz
            self.model = model
            self.totalCores = totalCores
            self.totalSockets = totalSockets
            self.vendor = vendor
        }
    }
}
