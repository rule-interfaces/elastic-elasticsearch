public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesIndexRoutingAllocation: Hashable, Sendable, JSON.Coded {
        public var enable: Elastic.Elasticsearch.IndicesIndexRoutingAllocation.Enable?
        public var include: Elastic.Elasticsearch.IndicesIndexRoutingAllocationInclude?
        public var require: [String: Elastic.Elasticsearch.IndicesIndexRoutingAllocation.Require]?
        public var initialRecovery: Elastic.Elasticsearch.IndicesIndexRoutingAllocationInitialRecovery?
        public var disk: Elastic.Elasticsearch.IndicesIndexRoutingAllocationDisk?

        public init(
            enable: Elastic.Elasticsearch.IndicesIndexRoutingAllocation.Enable? = nil,
            include: Elastic.Elasticsearch.IndicesIndexRoutingAllocationInclude? = nil,
            require: [String: Elastic.Elasticsearch.IndicesIndexRoutingAllocation.Require]? = nil,
            initialRecovery: Elastic.Elasticsearch.IndicesIndexRoutingAllocationInitialRecovery? = nil,
            disk: Elastic.Elasticsearch.IndicesIndexRoutingAllocationDisk? = nil
        ) {
            self.enable = enable
            self.include = include
            self.require = require
            self.initialRecovery = initialRecovery
            self.disk = disk
        }
    }
}

extension Elastic.Elasticsearch.IndicesIndexRoutingAllocation.Enable {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "primaries": .primaries
            case "new_primaries": .newPrimaries
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .primaries: "primaries"
        case .newPrimaries: "new_primaries"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IndicesIndexRoutingAllocation.Require {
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

extension Elastic.Elasticsearch.IndicesIndexRoutingAllocation {
    public enum Enable: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case primaries
        case newPrimaries
        case none
        case other(String)
    }
}

extension Elastic.Elasticsearch.IndicesIndexRoutingAllocation {
    public enum Require: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
