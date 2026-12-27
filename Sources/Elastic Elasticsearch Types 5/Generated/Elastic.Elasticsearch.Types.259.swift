public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptSort: Hashable, Sendable, JSON.Coded {
        public var script: Elastic.Elasticsearch.Script
        public var order: Elastic.Elasticsearch.ScriptSort.Order?
        public var type: Elastic.Elasticsearch.ScriptSort.TypeValue?
        public var mode: Elastic.Elasticsearch.ScriptSort.Mode?
        public var nested: Elastic.Elasticsearch.NestedSortValue?

        public init(
            script: Elastic.Elasticsearch.Script,
            order: Elastic.Elasticsearch.ScriptSort.Order? = nil,
            type: Elastic.Elasticsearch.ScriptSort.TypeValue? = nil,
            mode: Elastic.Elasticsearch.ScriptSort.Mode? = nil,
            nested: Elastic.Elasticsearch.NestedSortValue? = nil
        ) {
            self.script = script
            self.order = order
            self.type = type
            self.mode = mode
            self.nested = nested
        }
    }
}

extension Elastic.Elasticsearch.ScriptSort.Order {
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

extension Elastic.Elasticsearch.ScriptSort.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "number": .number
            case "version": .version
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .number: "number"
        case .version: "version"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.ScriptSort.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "min": .min
            case "max": .max
            case "sum": .sum
            case "avg": .avg
            case "median": .median
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .min: "min"
        case .max: "max"
        case .sum: "sum"
        case .avg: "avg"
        case .median: "median"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.ScriptSort {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension Elastic.Elasticsearch.ScriptSort {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case number
        case version
        case other(String)
    }
}

extension Elastic.Elasticsearch.ScriptSort {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case min
        case max
        case sum
        case avg
        case median
        case other(String)
    }
}
