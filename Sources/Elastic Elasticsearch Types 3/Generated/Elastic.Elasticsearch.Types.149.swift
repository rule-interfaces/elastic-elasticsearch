import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    public enum QueryDslFuzzyQuery: Hashable, Sendable, JSON.Coded {
        indirect case full(Elastic.Elasticsearch.QueryDslFuzzyQuery.Full)
        indirect case any(Elastic.Elasticsearch.QueryDslFuzzyQuery.`Any`)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.QueryDslFuzzyQuery.Full.Value {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.QueryDslFuzzyQuery.Full {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.QueryDslFuzzyQuery.`Any` {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.QueryDslFuzzyQuery {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["value"]) { return .full(try Elastic.Elasticsearch.QueryDslFuzzyQuery.Full.coder.parse(json: json)) }
                if json.isString || json.isNumber || json.isBool { return .any(try Elastic.Elasticsearch.QueryDslFuzzyQuery.`Any`.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .full(let value): try Elastic.Elasticsearch.QueryDslFuzzyQuery.Full.coder.json(value)
                case .any(let value): try Elastic.Elasticsearch.QueryDslFuzzyQuery.`Any`.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.QueryDslFuzzyQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Full: Hashable, Sendable, JSON.Coded {
        public var value: Elastic.Elasticsearch.QueryDslFuzzyQuery.Full.Value
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var maxExpansions: Int64?
        public var prefixLength: Int64?
        public var rewrite: String?
        public var transpositions: Bool?
        public var fuzziness: Elastic.Elasticsearch.Fuzziness?

        public init(
            value: Elastic.Elasticsearch.QueryDslFuzzyQuery.Full.Value,
            boost: Double? = nil,
            name: String? = nil,
            maxExpansions: Int64? = nil,
            prefixLength: Int64? = nil,
            rewrite: String? = nil,
            transpositions: Bool? = nil,
            fuzziness: Elastic.Elasticsearch.Fuzziness? = nil
        ) {
            self.value = value
            self.boost = boost
            self.name = name
            self.maxExpansions = maxExpansions
            self.prefixLength = prefixLength
            self.rewrite = rewrite
            self.transpositions = transpositions
            self.fuzziness = fuzziness
        }
    }
}

extension Elastic.Elasticsearch.QueryDslFuzzyQuery {
    public enum `Any`: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}
