public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum SearchHighlighterType: Hashable, Sendable, JSON.Coded {
        indirect case choice(Elastic.Elasticsearch.SearchHighlighterType.Choice)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.SearchHighlighterType.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "plain": .plain
            case "fvh": .fvh
            case "unified": .unified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .plain: "plain"
        case .fvh: "fvh"
        case .unified: "unified"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.SearchHighlighterType {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("plain"), .string("fvh"), .string("unified")].contains(json) {
                    return .choice(try Elastic.Elasticsearch.SearchHighlighterType.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Elastic.Elasticsearch.SearchHighlighterType.Choice.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.SearchHighlighterType {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plain
        case fvh
        case unified
        case other(String)
    }
}
