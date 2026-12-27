public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MigrationPostFeatureUpgradeMigrationFeature: Hashable, Sendable, JSON.Coded {
        public var featureName: String

        public init(featureName: String) {
            self.featureName = featureName
        }
    }
}
