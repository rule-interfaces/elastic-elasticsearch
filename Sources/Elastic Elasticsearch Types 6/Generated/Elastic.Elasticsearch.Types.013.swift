public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingDynamicTemplate: Hashable, Sendable, JSON.Coded {
        public var match: Elastic.Elasticsearch.MappingDynamicTemplate.Match?
        public var pathMatch: Elastic.Elasticsearch.MappingDynamicTemplate.PathMatch?
        public var unmatch: Elastic.Elasticsearch.MappingDynamicTemplate.Unmatch?
        public var pathUnmatch: Elastic.Elasticsearch.MappingDynamicTemplate.PathUnmatch?
        public var matchMappingType: Elastic.Elasticsearch.MappingDynamicTemplate.MatchMappingType?
        public var unmatchMappingType: Elastic.Elasticsearch.MappingDynamicTemplate.UnmatchMappingType?
        public var matchPattern: Elastic.Elasticsearch.MappingDynamicTemplate.MatchPattern?
        public var mapping: Elastic.Elasticsearch.MappingProperty?
        public var runtime: Elastic.Elasticsearch.MappingRuntimeField?

        public init(
            match: Elastic.Elasticsearch.MappingDynamicTemplate.Match? = nil,
            pathMatch: Elastic.Elasticsearch.MappingDynamicTemplate.PathMatch? = nil,
            unmatch: Elastic.Elasticsearch.MappingDynamicTemplate.Unmatch? = nil,
            pathUnmatch: Elastic.Elasticsearch.MappingDynamicTemplate.PathUnmatch? = nil,
            matchMappingType: Elastic.Elasticsearch.MappingDynamicTemplate.MatchMappingType? = nil,
            unmatchMappingType: Elastic.Elasticsearch.MappingDynamicTemplate.UnmatchMappingType? = nil,
            matchPattern: Elastic.Elasticsearch.MappingDynamicTemplate.MatchPattern? = nil,
            mapping: Elastic.Elasticsearch.MappingProperty? = nil,
            runtime: Elastic.Elasticsearch.MappingRuntimeField? = nil
        ) {
            self.match = match
            self.pathMatch = pathMatch
            self.unmatch = unmatch
            self.pathUnmatch = pathUnmatch
            self.matchMappingType = matchMappingType
            self.unmatchMappingType = unmatchMappingType
            self.matchPattern = matchPattern
            self.mapping = mapping
            self.runtime = runtime
        }
    }
}

extension Elastic.Elasticsearch.MappingDynamicTemplate.Match {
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

extension Elastic.Elasticsearch.MappingDynamicTemplate.PathMatch {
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

extension Elastic.Elasticsearch.MappingDynamicTemplate.Unmatch {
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

extension Elastic.Elasticsearch.MappingDynamicTemplate.PathUnmatch {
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

extension Elastic.Elasticsearch.MappingDynamicTemplate.MatchMappingType {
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

extension Elastic.Elasticsearch.MappingDynamicTemplate.UnmatchMappingType {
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

extension Elastic.Elasticsearch.MappingDynamicTemplate.MatchPattern {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "simple": .simple
            case "regex": .regex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .simple: "simple"
        case .regex: "regex"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingDynamicTemplate {
    public enum Match: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.MappingDynamicTemplate {
    public enum PathMatch: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.MappingDynamicTemplate {
    public enum Unmatch: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.MappingDynamicTemplate {
    public enum PathUnmatch: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.MappingDynamicTemplate {
    public enum MatchMappingType: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.MappingDynamicTemplate {
    public enum UnmatchMappingType: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.MappingDynamicTemplate {
    public enum MatchPattern: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case simple
        case regex
        case other(String)
    }
}
