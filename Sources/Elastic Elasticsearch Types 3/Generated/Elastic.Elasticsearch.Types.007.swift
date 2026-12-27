public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorFilteringRule: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var id: String
        public var order: Int64
        public var policy: Elastic.Elasticsearch.ConnectorFilteringRule.Policy
        public var rule: String
        public var value: String
        public var createdAt: Elastic.Elasticsearch.DateTime?
        public var updatedAt: Elastic.Elasticsearch.DateTime?

        public init(
            field: String,
            id: String,
            order: Int64,
            policy: Elastic.Elasticsearch.ConnectorFilteringRule.Policy,
            rule: String,
            value: String,
            createdAt: Elastic.Elasticsearch.DateTime? = nil,
            updatedAt: Elastic.Elasticsearch.DateTime? = nil
        ) {
            self.field = field
            self.id = id
            self.order = order
            self.policy = policy
            self.rule = rule
            self.value = value
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Elastic.Elasticsearch.ConnectorFilteringRule.Policy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exclude": .exclude
            case "include": .include
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exclude: "exclude"
        case .include: "include"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.ConnectorFilteringRule {
    public enum Policy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exclude
        case include
        case other(String)
    }
}
