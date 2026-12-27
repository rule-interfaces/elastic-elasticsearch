public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeInfoSettingsClusterElection: Hashable, Sendable, JSON.Coded {
        public var strategy: String

        public init(strategy: String) {
            self.strategy = strategy
        }
    }
}
