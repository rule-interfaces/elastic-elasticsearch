public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityRemoteIndicesPrivileges: Hashable, Sendable, JSON.Coded {
        public var clusters: Elastic.Elasticsearch.Names
        public var names: Elastic.Elasticsearch.SecurityRemoteIndicesPrivileges.Names
        public var privileges: [Elastic.Elasticsearch.SecurityIndexPrivilege]
        public var fieldSecurity: Elastic.Elasticsearch.SecurityFieldSecurity?
        public var query: Elastic.Elasticsearch.SecurityIndicesPrivilegesQuery?
        public var allowRestrictedIndices: Bool?

        public init(
            clusters: Elastic.Elasticsearch.Names,
            names: Elastic.Elasticsearch.SecurityRemoteIndicesPrivileges.Names,
            privileges: [Elastic.Elasticsearch.SecurityIndexPrivilege],
            fieldSecurity: Elastic.Elasticsearch.SecurityFieldSecurity? = nil,
            query: Elastic.Elasticsearch.SecurityIndicesPrivilegesQuery? = nil,
            allowRestrictedIndices: Bool? = nil
        ) {
            self.clusters = clusters
            self.names = names
            self.privileges = privileges
            self.fieldSecurity = fieldSecurity
            self.query = query
            self.allowRestrictedIndices = allowRestrictedIndices
        }
    }
}

extension Elastic.Elasticsearch.SecurityRemoteIndicesPrivileges.Names {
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

extension Elastic.Elasticsearch.SecurityRemoteIndicesPrivileges {
    public enum Names: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
