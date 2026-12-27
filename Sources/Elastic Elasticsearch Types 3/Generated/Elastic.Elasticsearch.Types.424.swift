public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesCgroupCpu: Hashable, Sendable, JSON.Coded {
        public var controlGroup: String?
        public var cfsPeriodMicros: Int64?
        public var cfsQuotaMicros: Int64?
        public var stat: Elastic.Elasticsearch.NodesCgroupCpuStat?

        public init(controlGroup: String? = nil, cfsPeriodMicros: Int64? = nil, cfsQuotaMicros: Int64? = nil, stat: Elastic.Elasticsearch.NodesCgroupCpuStat? = nil) {
            self.controlGroup = controlGroup
            self.cfsPeriodMicros = cfsPeriodMicros
            self.cfsQuotaMicros = cfsQuotaMicros
            self.stat = stat
        }
    }
}
