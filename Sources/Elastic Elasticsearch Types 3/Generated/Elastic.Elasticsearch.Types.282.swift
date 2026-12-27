public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthReportMasterIsStableIndicatorDetails: Hashable, Sendable, JSON.Coded {
        public var currentMaster: Elastic.Elasticsearch.HealthReportIndicatorNode
        public var recentMasters: [Elastic.Elasticsearch.HealthReportIndicatorNode]
        public var exceptionFetchingHistory: Elastic.Elasticsearch.HealthReportMasterIsStableIndicatorExceptionFetchingHistory?
        public var clusterFormation: [Elastic.Elasticsearch.HealthReportMasterIsStableIndicatorClusterFormationNode]?

        public init(
            currentMaster: Elastic.Elasticsearch.HealthReportIndicatorNode,
            recentMasters: [Elastic.Elasticsearch.HealthReportIndicatorNode],
            exceptionFetchingHistory: Elastic.Elasticsearch.HealthReportMasterIsStableIndicatorExceptionFetchingHistory? = nil,
            clusterFormation: [Elastic.Elasticsearch.HealthReportMasterIsStableIndicatorClusterFormationNode]? = nil
        ) {
            self.currentMaster = currentMaster
            self.recentMasters = recentMasters
            self.exceptionFetchingHistory = exceptionFetchingHistory
            self.clusterFormation = clusterFormation
        }
    }
}
