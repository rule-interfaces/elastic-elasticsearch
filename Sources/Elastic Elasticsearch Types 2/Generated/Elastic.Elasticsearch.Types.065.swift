public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecuritySuggestUserProfilesTotalUserProfiles: Hashable, Sendable, JSON.Coded {
        public var value: Int64
        public var relation: String

        public init(value: Int64, relation: String) {
            self.value = value
            self.relation = relation
        }
    }
}
