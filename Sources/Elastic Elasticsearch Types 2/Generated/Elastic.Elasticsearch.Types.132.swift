public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum ScriptLanguage: Hashable, Sendable, JSON.Coded {
        indirect case choice(Elastic.Elasticsearch.ScriptLanguage.Choice)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.ScriptLanguage.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "painless": .painless
            case "expression": .expression
            case "mustache": .mustache
            case "java": .java
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .painless: "painless"
        case .expression: "expression"
        case .mustache: "mustache"
        case .java: "java"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.ScriptLanguage {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("painless"), .string("expression"), .string("mustache"), .string("java")].contains(json) {
                    return .choice(try Elastic.Elasticsearch.ScriptLanguage.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Elastic.Elasticsearch.ScriptLanguage.Choice.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.ScriptLanguage {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case painless
        case expression
        case mustache
        case java
        case other(String)
    }
}
