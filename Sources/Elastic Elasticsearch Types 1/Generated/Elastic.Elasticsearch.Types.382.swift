public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthReportMasterIsStableIndicatorClusterFormationNode: Hashable, Sendable, JSON.Coded {
        public var nodeId: String
        public var clusterFormationMessage: String
        public var name: String?

        public init(nodeId: String, clusterFormationMessage: String, name: String? = nil) {
            self.nodeId = nodeId
            self.clusterFormationMessage = clusterFormationMessage
            self.name = name
        }
    }
}
