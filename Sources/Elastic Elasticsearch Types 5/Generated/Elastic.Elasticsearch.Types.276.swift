public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsIpPrefixBucket: Hashable, Sendable, JSON.Coded {
        public var docCount: Int64
        public var isIpv6: Bool
        public var key: String
        public var prefixLength: Int64
        public var netmask: String?
        @Rest
        public var additional: [String: Elastic.Elasticsearch.AggregationsAggregate]

        public init(docCount: Int64, isIpv6: Bool, key: String, prefixLength: Int64, netmask: String? = nil, additional: [String: Elastic.Elasticsearch.AggregationsAggregate] = [:]) {
            self.docCount = docCount
            self.isIpv6 = isIpv6
            self.key = key
            self.prefixLength = prefixLength
            self.netmask = netmask
            self.additional = additional
        }
    }
}
