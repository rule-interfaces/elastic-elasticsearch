public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthReportDiagnosis: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var action: String
        public var affectedResources: Elastic.Elasticsearch.HealthReportDiagnosisAffectedResources
        public var cause: String
        public var helpUrl: String

        public init(id: String, action: String, affectedResources: Elastic.Elasticsearch.HealthReportDiagnosisAffectedResources, cause: String, helpUrl: String) {
            self.id = id
            self.action = action
            self.affectedResources = affectedResources
            self.cause = cause
            self.helpUrl = helpUrl
        }
    }
}
