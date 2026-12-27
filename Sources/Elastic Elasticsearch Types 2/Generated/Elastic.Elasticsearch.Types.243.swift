public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum QueryDslSimpleQueryStringFlags: Hashable, Sendable, JSON.Coded {
        indirect case choice(Elastic.Elasticsearch.QueryDslSimpleQueryStringFlags.Choice)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.QueryDslSimpleQueryStringFlags.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "AND": .and
            case "NOT": .not
            case "OR": .or
            case "PREFIX": .prefix
            case "PHRASE": .phrase
            case "PRECEDENCE": .precedence
            case "ESCAPE": .escape
            case "WHITESPACE": .whitespace
            case "FUZZY": .fuzzy
            case "NEAR": .near
            case "SLOP": .slop
            case "ALL": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .and: "AND"
        case .not: "NOT"
        case .or: "OR"
        case .prefix: "PREFIX"
        case .phrase: "PHRASE"
        case .precedence: "PRECEDENCE"
        case .escape: "ESCAPE"
        case .whitespace: "WHITESPACE"
        case .fuzzy: "FUZZY"
        case .near: "NEAR"
        case .slop: "SLOP"
        case .all: "ALL"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.QueryDslSimpleQueryStringFlags {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString
                    && [
                        .string("NONE"),
                        .string("AND"),
                        .string("NOT"),
                        .string("OR"),
                        .string("PREFIX"),
                        .string("PHRASE"),
                        .string("PRECEDENCE"),
                        .string("ESCAPE"),
                        .string("WHITESPACE"),
                        .string("FUZZY"),
                        .string("NEAR"),
                        .string("SLOP"),
                        .string("ALL"),
                    ].contains(json)
                {
                    return .choice(try Elastic.Elasticsearch.QueryDslSimpleQueryStringFlags.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Elastic.Elasticsearch.QueryDslSimpleQueryStringFlags.Choice.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.QueryDslSimpleQueryStringFlags {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case and
        case not
        case or
        case prefix
        case phrase
        case precedence
        case escape
        case whitespace
        case fuzzy
        case near
        case slop
        case all
        case other(String)
    }
}
