public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageSecurityRolesNative: Hashable, Sendable, JSON.Coded {
        public var dls: Bool
        public var fls: Bool
        public var size: Int64

        public init(dls: Bool, fls: Bool, size: Int64) {
            self.dls = dls
            self.fls = fls
            self.size = size
        }
    }
}
