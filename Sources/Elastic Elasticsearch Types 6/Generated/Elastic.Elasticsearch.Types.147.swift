public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityGetServiceAccountsBuiltInServiceAccount: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.SecurityGetServiceAccountsBuiltInServiceAccount.TypeValue
        public var roleDescriptor: Elastic.Elasticsearch.SecurityRoleDescriptorRead

        public init(roleDescriptor: Elastic.Elasticsearch.SecurityRoleDescriptorRead) {
            self.roleDescriptor = roleDescriptor
            self.type = .builtIn
        }

        private init(type: Elastic.Elasticsearch.SecurityGetServiceAccountsBuiltInServiceAccount.TypeValue, roleDescriptor: Elastic.Elasticsearch.SecurityRoleDescriptorRead) {
            self.type = type
            self.roleDescriptor = roleDescriptor
        }
    }
}

extension Elastic.Elasticsearch.SecurityGetServiceAccountsBuiltInServiceAccount.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.SecurityGetServiceAccountsBuiltInServiceAccount {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case builtIn = "built_in"
    }
}
