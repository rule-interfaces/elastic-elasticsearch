public import JSON

extension Elastic.Elasticsearch {
    public enum ExpandWildcards: Hashable, Sendable, JSON.Coded {
        indirect case choice(Elastic.Elasticsearch.ExpandWildcards.Choice)
        indirect case list([Elastic.Elasticsearch.ExpandWildcards.List])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.ExpandWildcards.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "open": .open
            case "closed": .closed
            case "hidden": .hidden
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .open: "open"
        case .closed: "closed"
        case .hidden: "hidden"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.ExpandWildcards.List {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "open": .open
            case "closed": .closed
            case "hidden": .hidden
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .open: "open"
        case .closed: "closed"
        case .hidden: "hidden"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.ExpandWildcards {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("all"), .string("open"), .string("closed"), .string("hidden"), .string("none")].contains(json) {
                    return .choice(try Elastic.Elasticsearch.ExpandWildcards.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.ExpandWildcards.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Elastic.Elasticsearch.ExpandWildcards.Choice.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.ExpandWildcards.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.ExpandWildcards {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case open
        case closed
        case hidden
        case none
        case other(String)
    }
}

extension Elastic.Elasticsearch.ExpandWildcards {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case open
        case closed
        case hidden
        case none
        case other(String)
    }
}
