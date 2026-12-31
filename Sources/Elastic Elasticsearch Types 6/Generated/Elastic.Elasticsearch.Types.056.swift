import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityApiKey: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var type: Elastic.Elasticsearch.SecurityApiKey.TypeValue
        public var creation: Int64
        public var invalidated: Bool
        public var username: String
        public var realm: String
        public var metadata: [String: JSON]
        public var expiration: Int64?
        public var invalidation: Int64?
        public var realmType: String?
        public var roleDescriptors: [String: Elastic.Elasticsearch.SecurityRoleDescriptor]?
        public var limitedBy: [[String: Elastic.Elasticsearch.SecurityRoleDescriptor]]?
        public var access: Elastic.Elasticsearch.SecurityAccess?
        public var certificateIdentity: String?
        public var profileUid: String?
        @Named("_sort")
        public var sort: [Elastic.Elasticsearch.FieldValue]?

        public init(
            id: String,
            name: String,
            type: Elastic.Elasticsearch.SecurityApiKey.TypeValue,
            creation: Int64,
            invalidated: Bool,
            username: String,
            realm: String,
            metadata: [String: JSON],
            expiration: Int64? = nil,
            invalidation: Int64? = nil,
            realmType: String? = nil,
            roleDescriptors: [String: Elastic.Elasticsearch.SecurityRoleDescriptor]? = nil,
            limitedBy: [[String: Elastic.Elasticsearch.SecurityRoleDescriptor]]? = nil,
            access: Elastic.Elasticsearch.SecurityAccess? = nil,
            certificateIdentity: String? = nil,
            profileUid: String? = nil,
            sort: [Elastic.Elasticsearch.FieldValue]? = nil
        ) {
            self.id = id
            self.name = name
            self.type = type
            self.creation = creation
            self.invalidated = invalidated
            self.username = username
            self.realm = realm
            self.metadata = metadata
            self.expiration = expiration
            self.invalidation = invalidation
            self.realmType = realmType
            self.roleDescriptors = roleDescriptors
            self.limitedBy = limitedBy
            self.access = access
            self.certificateIdentity = certificateIdentity
            self.profileUid = profileUid
            self.sort = sort
        }
    }
}

extension Elastic.Elasticsearch.SecurityApiKey.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rest": .rest
            case "cross_cluster": .crossCluster
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rest: "rest"
        case .crossCluster: "cross_cluster"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.SecurityApiKey {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rest
        case crossCluster
        case other(String)
    }
}
