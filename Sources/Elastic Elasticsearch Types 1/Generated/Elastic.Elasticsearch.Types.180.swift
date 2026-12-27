public import JSON

extension Elastic.Elasticsearch {
    public enum AggregationsAggregateOrder: Hashable, Sendable, JSON.Coded {
        indirect case object([String: Elastic.Elasticsearch.AggregationsAggregateOrder.Object])
        indirect case list([[String: Elastic.Elasticsearch.AggregationsAggregateOrder.List]])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsAggregateOrder.Object {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AggregationsAggregateOrder.List {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AggregationsAggregateOrder {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try JSON.Dictionary(Elastic.Elasticsearch.AggregationsAggregateOrder.Object.coder).parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.Dictionary(Elastic.Elasticsearch.AggregationsAggregateOrder.List.coder)).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.Dictionary(Elastic.Elasticsearch.AggregationsAggregateOrder.Object.coder).json(value)
                case .list(let value): try JSON.Array(JSON.Dictionary(Elastic.Elasticsearch.AggregationsAggregateOrder.List.coder)).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AggregationsAggregateOrder {
    public enum Object: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension Elastic.Elasticsearch.AggregationsAggregateOrder {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}
