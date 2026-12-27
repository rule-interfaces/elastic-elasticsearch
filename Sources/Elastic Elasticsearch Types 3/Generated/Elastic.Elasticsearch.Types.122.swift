public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityRoleMappingRule: Hashable, Sendable, JSON.Coded {
        public var any: [Elastic.Elasticsearch.SecurityRoleMappingRule]?
        public var all: [Elastic.Elasticsearch.SecurityRoleMappingRule]?
        public var field: [String: Elastic.Elasticsearch.SecurityRoleMappingRule.Field]?
        public var except: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.SecurityRoleMappingRule>?

        public init(
            any: [Elastic.Elasticsearch.SecurityRoleMappingRule]? = nil,
            all: [Elastic.Elasticsearch.SecurityRoleMappingRule]? = nil,
            field: [String: Elastic.Elasticsearch.SecurityRoleMappingRule.Field]? = nil,
            except: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.SecurityRoleMappingRule>? = nil
        ) {
            self.any = any
            self.all = all
            self.field = field
            self.except = except
        }
    }
}

extension Elastic.Elasticsearch.SecurityRoleMappingRule.Field {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber || json.isString || json.isBool { return .any(try Elastic.Elasticsearch.FieldValue.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.FieldValue.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Elastic.Elasticsearch.FieldValue.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.FieldValue.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.SecurityRoleMappingRule {
    public enum Field: Hashable, Sendable, JSON.Coded {
        indirect case any(Elastic.Elasticsearch.FieldValue)
        indirect case list([Elastic.Elasticsearch.FieldValue])
        case other(JSON)
    }
}
