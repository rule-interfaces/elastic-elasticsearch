public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageIpFilter: Hashable, Sendable, JSON.Coded {
        public var http: Bool
        public var transport: Bool

        public init(http: Bool, transport: Bool) {
            self.http = http
            self.transport = transport
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageRoleMapping: Hashable, Sendable, JSON.Coded {
        public var enabled: Int64
        public var size: Int64

        public init(enabled: Int64, size: Int64) {
            self.enabled = enabled
            self.size = size
        }
    }
}
