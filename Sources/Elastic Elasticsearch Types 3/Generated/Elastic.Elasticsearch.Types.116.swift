import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityUserProfileWithMetadata: Hashable, Sendable, JSON.Coded {
        public var uid: String
        public var user: Elastic.Elasticsearch.SecurityUserProfileUser
        public var data: [String: JSON]
        public var labels: [String: JSON]
        public var lastSynchronized: Int64
        @Named("_doc")
        public var doc: Elastic.Elasticsearch.SecurityUserProfileHitMetadata
        public var enabled: Bool?

        public init(
            uid: String,
            user: Elastic.Elasticsearch.SecurityUserProfileUser,
            data: [String: JSON],
            labels: [String: JSON],
            lastSynchronized: Int64,
            doc: Elastic.Elasticsearch.SecurityUserProfileHitMetadata,
            enabled: Bool? = nil
        ) {
            self.uid = uid
            self.user = user
            self.data = data
            self.labels = labels
            self.lastSynchronized = lastSynchronized
            self.doc = doc
            self.enabled = enabled
        }
    }
}
