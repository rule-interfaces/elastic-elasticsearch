public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MigrationGetFeatureUpgradeStatusMigrationFeatureIndexInfo: Hashable, Sendable, JSON.Coded {
        public var index: String
        public var version: String
        public var failureCause: Elastic.Elasticsearch.ErrorCause?

        public init(index: String, version: String, failureCause: Elastic.Elasticsearch.ErrorCause? = nil) {
            self.index = index
            self.version = version
            self.failureCause = failureCause
        }
    }
}
