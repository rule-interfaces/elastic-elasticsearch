public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthReportDiagnosisAffectedResources: Hashable, Sendable, JSON.Coded {
        public var indices: Elastic.Elasticsearch.Indices?
        public var nodes: [Elastic.Elasticsearch.HealthReportIndicatorNode]?
        public var slmPolicies: [String]?
        public var featureStates: [String]?
        public var snapshotRepositories: [String]?

        public init(
            indices: Elastic.Elasticsearch.Indices? = nil,
            nodes: [Elastic.Elasticsearch.HealthReportIndicatorNode]? = nil,
            slmPolicies: [String]? = nil,
            featureStates: [String]? = nil,
            snapshotRepositories: [String]? = nil
        ) {
            self.indices = indices
            self.nodes = nodes
            self.slmPolicies = slmPolicies
            self.featureStates = featureStates
            self.snapshotRepositories = snapshotRepositories
        }
    }
}
