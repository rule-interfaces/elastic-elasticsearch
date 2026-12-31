public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsClusterJvmVersion: Hashable, Sendable, JSON.Coded {
        public var bundledJdk: Bool
        public var count: Int64
        public var usingBundledJdk: Bool
        public var version: String
        public var vmName: String
        public var vmVendor: String
        public var vmVersion: String

        public init(bundledJdk: Bool, count: Int64, usingBundledJdk: Bool, version: String, vmName: String, vmVendor: String, vmVersion: String) {
            self.bundledJdk = bundledJdk
            self.count = count
            self.usingBundledJdk = usingBundledJdk
            self.version = version
            self.vmName = vmName
            self.vmVendor = vmVendor
            self.vmVersion = vmVersion
        }
    }
}
