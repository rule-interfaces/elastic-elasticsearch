public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotInfoFeatureState: Hashable, Sendable, JSON.Coded {
        public var featureName: String
        public var indices: Elastic.Elasticsearch.Indices

        public init(featureName: String, indices: Elastic.Elasticsearch.Indices) {
            self.featureName = featureName
            self.indices = indices
        }
    }
}
