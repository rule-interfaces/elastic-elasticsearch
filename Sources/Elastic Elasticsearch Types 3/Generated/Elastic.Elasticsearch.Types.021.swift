public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesIndexSegmentSort: Hashable, Sendable, JSON.Coded {
        public var field: Elastic.Elasticsearch.Fields?
        public var order: Elastic.Elasticsearch.IndicesIndexSegmentSort.Order?
        public var mode: Elastic.Elasticsearch.IndicesIndexSegmentSort.Mode?
        public var missing: Elastic.Elasticsearch.IndicesIndexSegmentSort.Missing?

        public init(
            field: Elastic.Elasticsearch.Fields? = nil,
            order: Elastic.Elasticsearch.IndicesIndexSegmentSort.Order? = nil,
            mode: Elastic.Elasticsearch.IndicesIndexSegmentSort.Mode? = nil,
            missing: Elastic.Elasticsearch.IndicesIndexSegmentSort.Missing? = nil
        ) {
            self.field = field
            self.order = order
            self.mode = mode
            self.missing = missing
        }
    }
}

extension Elastic.Elasticsearch.IndicesIndexSegmentSort.Order.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "ASC": .asc2
            case "desc": .desc
            case "DESC": .desc2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .asc2: "ASC"
        case .desc: "desc"
        case .desc2: "DESC"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IndicesIndexSegmentSort.Order.List {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "ASC": .asc2
            case "desc": .desc
            case "DESC": .desc2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .asc2: "ASC"
        case .desc: "desc"
        case .desc2: "DESC"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IndicesIndexSegmentSort.Order {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("asc"), .string("ASC"), .string("desc"), .string("DESC")].contains(json) {
                    return .choice(try Elastic.Elasticsearch.IndicesIndexSegmentSort.Order.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.IndicesIndexSegmentSort.Order.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Elastic.Elasticsearch.IndicesIndexSegmentSort.Order.Choice.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.IndicesIndexSegmentSort.Order.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.IndicesIndexSegmentSort.Order {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case asc2
        case desc
        case desc2
        case other(String)
    }
}

extension Elastic.Elasticsearch.IndicesIndexSegmentSort.Order {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case asc2
        case desc
        case desc2
        case other(String)
    }
}

extension Elastic.Elasticsearch.IndicesIndexSegmentSort.Mode.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "min": .min
            case "MIN": .min2
            case "max": .max
            case "MAX": .max2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .min: "min"
        case .min2: "MIN"
        case .max: "max"
        case .max2: "MAX"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IndicesIndexSegmentSort.Mode.List {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "min": .min
            case "MIN": .min2
            case "max": .max
            case "MAX": .max2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .min: "min"
        case .min2: "MIN"
        case .max: "max"
        case .max2: "MAX"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IndicesIndexSegmentSort.Mode {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("min"), .string("MIN"), .string("max"), .string("MAX")].contains(json) {
                    return .choice(try Elastic.Elasticsearch.IndicesIndexSegmentSort.Mode.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.IndicesIndexSegmentSort.Mode.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Elastic.Elasticsearch.IndicesIndexSegmentSort.Mode.Choice.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.IndicesIndexSegmentSort.Mode.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.IndicesIndexSegmentSort.Mode {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case min
        case min2
        case max
        case max2
        case other(String)
    }
}

extension Elastic.Elasticsearch.IndicesIndexSegmentSort.Mode {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case min
        case min2
        case max
        case max2
        case other(String)
    }
}

extension Elastic.Elasticsearch.IndicesIndexSegmentSort.Missing.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "_last": .last
            case "_first": .first
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .last: "_last"
        case .first: "_first"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IndicesIndexSegmentSort.Missing.List {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "_last": .last
            case "_first": .first
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .last: "_last"
        case .first: "_first"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IndicesIndexSegmentSort.Missing {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("_last"), .string("_first")].contains(json) { return .choice(try Elastic.Elasticsearch.IndicesIndexSegmentSort.Missing.Choice.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.IndicesIndexSegmentSort.Missing.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Elastic.Elasticsearch.IndicesIndexSegmentSort.Missing.Choice.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.IndicesIndexSegmentSort.Missing.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.IndicesIndexSegmentSort.Missing {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case last
        case first
        case other(String)
    }
}

extension Elastic.Elasticsearch.IndicesIndexSegmentSort.Missing {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case last
        case first
        case other(String)
    }
}

extension Elastic.Elasticsearch.IndicesIndexSegmentSort {
    public enum Order: Hashable, Sendable, JSON.Coded {
        indirect case choice(Elastic.Elasticsearch.IndicesIndexSegmentSort.Order.Choice)
        indirect case list([Elastic.Elasticsearch.IndicesIndexSegmentSort.Order.List])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.IndicesIndexSegmentSort {
    public enum Mode: Hashable, Sendable, JSON.Coded {
        indirect case choice(Elastic.Elasticsearch.IndicesIndexSegmentSort.Mode.Choice)
        indirect case list([Elastic.Elasticsearch.IndicesIndexSegmentSort.Mode.List])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.IndicesIndexSegmentSort {
    public enum Missing: Hashable, Sendable, JSON.Coded {
        indirect case choice(Elastic.Elasticsearch.IndicesIndexSegmentSort.Missing.Choice)
        indirect case list([Elastic.Elasticsearch.IndicesIndexSegmentSort.Missing.List])
        case other(JSON)
    }
}
