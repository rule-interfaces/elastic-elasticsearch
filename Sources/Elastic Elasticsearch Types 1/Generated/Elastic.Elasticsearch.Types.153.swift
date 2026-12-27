public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesMappingLimitSettingsTotalFields: Hashable, Sendable, JSON.Coded {
        public var limit: Elastic.Elasticsearch.IndicesMappingLimitSettingsTotalFields.Limit?
        public var ignoreDynamicBeyondLimit: Elastic.Elasticsearch.IndicesMappingLimitSettingsTotalFields.IgnoreDynamicBeyondLimit?

        public init(
            limit: Elastic.Elasticsearch.IndicesMappingLimitSettingsTotalFields.Limit? = nil,
            ignoreDynamicBeyondLimit: Elastic.Elasticsearch.IndicesMappingLimitSettingsTotalFields.IgnoreDynamicBeyondLimit? = nil
        ) {
            self.limit = limit
            self.ignoreDynamicBeyondLimit = ignoreDynamicBeyondLimit
        }
    }
}

extension Elastic.Elasticsearch.IndicesMappingLimitSettingsTotalFields.Limit {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.IndicesMappingLimitSettingsTotalFields.IgnoreDynamicBeyondLimit {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.IndicesMappingLimitSettingsTotalFields {
    public enum Limit: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.IndicesMappingLimitSettingsTotalFields {
    public enum IgnoreDynamicBeyondLimit: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case text(String)
        case other(JSON)
    }
}
