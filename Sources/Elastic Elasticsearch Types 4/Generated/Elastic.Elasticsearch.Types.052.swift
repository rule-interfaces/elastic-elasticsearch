public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceRegionPolicyDoc: Hashable, Sendable, JSON.Coded {
        public var regionPolicy: Elastic.Elasticsearch.InferenceRegionPolicy
        public var createdAt: Elastic.Elasticsearch.DateTime
        public var createdBy: String?
        public var updatedAt: Elastic.Elasticsearch.DateTime?
        public var updatedBy: String?

        public init(
            regionPolicy: Elastic.Elasticsearch.InferenceRegionPolicy,
            createdAt: Elastic.Elasticsearch.DateTime,
            createdBy: String? = nil,
            updatedAt: Elastic.Elasticsearch.DateTime? = nil,
            updatedBy: String? = nil
        ) {
            self.regionPolicy = regionPolicy
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
        }
    }
}
