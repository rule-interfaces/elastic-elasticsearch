import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeInfoSettingsHttp: Hashable, Sendable, JSON.Coded {
        public var type: Elastic.Elasticsearch.NodesInfoNodeInfoSettingsHttpType
        @Named("type.default")
        public var typeDefault: String?
        public var compression: Elastic.Elasticsearch.NodesInfoNodeInfoSettingsHttp.Compression?
        public var port: Elastic.Elasticsearch.NodesInfoNodeInfoSettingsHttp.Port?

        public init(
            type: Elastic.Elasticsearch.NodesInfoNodeInfoSettingsHttpType,
            typeDefault: String? = nil,
            compression: Elastic.Elasticsearch.NodesInfoNodeInfoSettingsHttp.Compression? = nil,
            port: Elastic.Elasticsearch.NodesInfoNodeInfoSettingsHttp.Port? = nil
        ) {
            self.type = type
            self.typeDefault = typeDefault
            self.compression = compression
            self.port = port
        }
    }
}

extension Elastic.Elasticsearch.NodesInfoNodeInfoSettingsHttp.Compression {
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

extension Elastic.Elasticsearch.NodesInfoNodeInfoSettingsHttp.Port {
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

extension Elastic.Elasticsearch.NodesInfoNodeInfoSettingsHttp {
    public enum Compression: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.NodesInfoNodeInfoSettingsHttp {
    public enum Port: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}
