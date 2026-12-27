public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum SecurityDataSourcePrivilege: Hashable, Sendable, JSON.Coded {
        indirect case choice(Elastic.Elasticsearch.SecurityDataSourcePrivilege.Choice)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.SecurityDataSourcePrivilege.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "read_metadata": .readMetadata
            case "read": .read
            case "manage": .manage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .readMetadata: "read_metadata"
        case .read: "read"
        case .manage: "manage"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.SecurityDataSourcePrivilege {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("create"), .string("delete"), .string("read_metadata"), .string("read"), .string("manage")].contains(json) {
                    return .choice(try Elastic.Elasticsearch.SecurityDataSourcePrivilege.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Elastic.Elasticsearch.SecurityDataSourcePrivilege.Choice.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.SecurityDataSourcePrivilege {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case readMetadata
        case read
        case manage
        case other(String)
    }
}
