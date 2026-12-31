public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_6
public import JSON

extension Elastic.Elasticsearch {
    public enum SecurityGetServiceAccountsServiceAccountInfo: Hashable, Sendable, JSON.Coded {
        indirect case securityGetServiceAccountsBuiltInServiceAccount(Elastic.Elasticsearch.SecurityGetServiceAccountsBuiltInServiceAccount)
        indirect case securityGetServiceAccountsUserManagedServiceAccount(Elastic.Elasticsearch.SecurityGetServiceAccountsUserManagedServiceAccount)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.SecurityGetServiceAccountsServiceAccountInfo {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("user_managed") {
                    return .securityGetServiceAccountsUserManagedServiceAccount(try Elastic.Elasticsearch.SecurityGetServiceAccountsUserManagedServiceAccount.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("built_in") {
                    return .securityGetServiceAccountsBuiltInServiceAccount(try Elastic.Elasticsearch.SecurityGetServiceAccountsBuiltInServiceAccount.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .securityGetServiceAccountsBuiltInServiceAccount(let value): try Elastic.Elasticsearch.SecurityGetServiceAccountsBuiltInServiceAccount.coder.json(value)
                case .securityGetServiceAccountsUserManagedServiceAccount(let value): try Elastic.Elasticsearch.SecurityGetServiceAccountsUserManagedServiceAccount.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
