public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityGetServiceAccountsUserManagedServiceAccount: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.SecurityGetServiceAccountsUserManagedServiceAccount.TypeValue
        public var roles: [String]
        public var enabled: Bool
        public var description: String?
        public var createdBy: Elastic.Elasticsearch.SecurityGetServiceAccountsServiceAccountAuthor?
        public var createdAt: Int64?
        public var createdByProfileUid: String?
        public var updatedBy: Elastic.Elasticsearch.SecurityGetServiceAccountsServiceAccountAuthor?
        public var updatedAt: Int64?
        public var updatedByProfileUid: String?

        public init(
            roles: [String],
            enabled: Bool,
            description: String? = nil,
            createdBy: Elastic.Elasticsearch.SecurityGetServiceAccountsServiceAccountAuthor? = nil,
            createdAt: Int64? = nil,
            createdByProfileUid: String? = nil,
            updatedBy: Elastic.Elasticsearch.SecurityGetServiceAccountsServiceAccountAuthor? = nil,
            updatedAt: Int64? = nil,
            updatedByProfileUid: String? = nil
        ) {
            self.roles = roles
            self.enabled = enabled
            self.description = description
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.createdByProfileUid = createdByProfileUid
            self.updatedBy = updatedBy
            self.updatedAt = updatedAt
            self.updatedByProfileUid = updatedByProfileUid
            self.type = .userManaged
        }

        private init(
            type: Elastic.Elasticsearch.SecurityGetServiceAccountsUserManagedServiceAccount.TypeValue,
            roles: [String],
            enabled: Bool,
            description: String?,
            createdBy: Elastic.Elasticsearch.SecurityGetServiceAccountsServiceAccountAuthor?,
            createdAt: Int64?,
            createdByProfileUid: String?,
            updatedBy: Elastic.Elasticsearch.SecurityGetServiceAccountsServiceAccountAuthor?,
            updatedAt: Int64?,
            updatedByProfileUid: String?
        ) {
            self.type = type
            self.roles = roles
            self.enabled = enabled
            self.description = description
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.createdByProfileUid = createdByProfileUid
            self.updatedBy = updatedBy
            self.updatedAt = updatedAt
            self.updatedByProfileUid = updatedByProfileUid
        }
    }
}

extension Elastic.Elasticsearch.SecurityGetServiceAccountsUserManagedServiceAccount.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.SecurityGetServiceAccountsUserManagedServiceAccount {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userManaged = "user_managed"
    }
}
