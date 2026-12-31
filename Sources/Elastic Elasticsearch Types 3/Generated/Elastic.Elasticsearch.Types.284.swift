public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthReportShardsCapacityIndicatorDetails: Hashable, Sendable, JSON.Coded {
        public var data: Elastic.Elasticsearch.HealthReportShardsCapacityIndicatorTierDetail
        public var frozen: Elastic.Elasticsearch.HealthReportShardsCapacityIndicatorTierDetail

        public init(data: Elastic.Elasticsearch.HealthReportShardsCapacityIndicatorTierDetail, frozen: Elastic.Elasticsearch.HealthReportShardsCapacityIndicatorTierDetail) {
            self.data = data
            self.frozen = frozen
        }
    }
}
