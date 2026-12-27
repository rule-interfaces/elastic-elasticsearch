public import JSON

extension Elastic.Elasticsearch {
    public enum IndicesStorageType: Hashable, Sendable, JSON.Coded {
        indirect case choice(Elastic.Elasticsearch.IndicesStorageType.Choice)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.IndicesStorageType.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fs": .fs
            case "niofs": .niofs
            case "mmapfs": .mmapfs
            case "hybridfs": .hybridfs
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fs: "fs"
        case .niofs: "niofs"
        case .mmapfs: "mmapfs"
        case .hybridfs: "hybridfs"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IndicesStorageType {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("fs"), .string("niofs"), .string("mmapfs"), .string("hybridfs")].contains(json) {
                    return .choice(try Elastic.Elasticsearch.IndicesStorageType.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Elastic.Elasticsearch.IndicesStorageType.Choice.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.IndicesStorageType {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fs
        case niofs
        case mmapfs
        case hybridfs
        case other(String)
    }
}
