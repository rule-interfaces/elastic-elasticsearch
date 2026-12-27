public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityUserIndicesPrivileges: Hashable, Sendable, JSON.Coded {
        public var names: Elastic.Elasticsearch.SecurityUserIndicesPrivileges.Names
        public var privileges: [Elastic.Elasticsearch.SecurityIndexPrivilege]
        public var allowRestrictedIndices: Bool
        public var fieldSecurity: [Elastic.Elasticsearch.SecurityFieldSecurity]?
        public var query: [Elastic.Elasticsearch.SecurityIndicesPrivilegesQuery]?

        public init(
            names: Elastic.Elasticsearch.SecurityUserIndicesPrivileges.Names,
            privileges: [Elastic.Elasticsearch.SecurityIndexPrivilege],
            allowRestrictedIndices: Bool,
            fieldSecurity: [Elastic.Elasticsearch.SecurityFieldSecurity]? = nil,
            query: [Elastic.Elasticsearch.SecurityIndicesPrivilegesQuery]? = nil
        ) {
            self.names = names
            self.privileges = privileges
            self.allowRestrictedIndices = allowRestrictedIndices
            self.fieldSecurity = fieldSecurity
            self.query = query
        }
    }
}

extension Elastic.Elasticsearch.SecurityUserIndicesPrivileges.Names {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.SecurityUserIndicesPrivileges {
    public enum Names: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
