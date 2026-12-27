public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageDataTiers: Hashable, Sendable, JSON.Coded {
        public var available: Bool
        public var enabled: Bool
        public var dataWarm: Elastic.Elasticsearch.XpackUsageDataTierPhaseStatistics
        public var dataCold: Elastic.Elasticsearch.XpackUsageDataTierPhaseStatistics
        public var dataContent: Elastic.Elasticsearch.XpackUsageDataTierPhaseStatistics
        public var dataHot: Elastic.Elasticsearch.XpackUsageDataTierPhaseStatistics
        public var dataFrozen: Elastic.Elasticsearch.XpackUsageDataTierPhaseStatistics?

        public init(
            available: Bool,
            enabled: Bool,
            dataWarm: Elastic.Elasticsearch.XpackUsageDataTierPhaseStatistics,
            dataCold: Elastic.Elasticsearch.XpackUsageDataTierPhaseStatistics,
            dataContent: Elastic.Elasticsearch.XpackUsageDataTierPhaseStatistics,
            dataHot: Elastic.Elasticsearch.XpackUsageDataTierPhaseStatistics,
            dataFrozen: Elastic.Elasticsearch.XpackUsageDataTierPhaseStatistics? = nil
        ) {
            self.available = available
            self.enabled = enabled
            self.dataWarm = dataWarm
            self.dataCold = dataCold
            self.dataContent = dataContent
            self.dataHot = dataHot
            self.dataFrozen = dataFrozen
        }
    }
}
