public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityHasPrivilegesUserProfileHasPrivilegesUserProfileErrors: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var details: [String: Elastic.Elasticsearch.ErrorCause]

        public init(count: Int64, details: [String: Elastic.Elasticsearch.ErrorCause]) {
            self.count = count
            self.details = details
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityUserProfile: Hashable, Sendable, JSON.Coded {
        public var uid: String
        public var user: Elastic.Elasticsearch.SecurityUserProfileUser
        public var data: [String: JSON]
        public var labels: [String: JSON]
        public var enabled: Bool?

        public init(uid: String, user: Elastic.Elasticsearch.SecurityUserProfileUser, data: [String: JSON], labels: [String: JSON], enabled: Bool? = nil) {
            self.uid = uid
            self.user = user
            self.data = data
            self.labels = labels
            self.enabled = enabled
        }
    }
}
