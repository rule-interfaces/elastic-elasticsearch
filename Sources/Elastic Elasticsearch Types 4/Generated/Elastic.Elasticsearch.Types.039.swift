public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesIndexSettingsLifecycle: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var indexingComplete: Elastic.Elasticsearch.Stringifiedboolean?
        public var originationDate: Int64?
        public var parseOriginationDate: Bool?
        public var step: Elastic.Elasticsearch.IndicesIndexSettingsLifecycleStep?
        public var rolloverAlias: String?
        public var preferIlm: Elastic.Elasticsearch.IndicesIndexSettingsLifecycle.PreferIlm?

        public init(
            name: String? = nil,
            indexingComplete: Elastic.Elasticsearch.Stringifiedboolean? = nil,
            originationDate: Int64? = nil,
            parseOriginationDate: Bool? = nil,
            step: Elastic.Elasticsearch.IndicesIndexSettingsLifecycleStep? = nil,
            rolloverAlias: String? = nil,
            preferIlm: Elastic.Elasticsearch.IndicesIndexSettingsLifecycle.PreferIlm? = nil
        ) {
            self.name = name
            self.indexingComplete = indexingComplete
            self.originationDate = originationDate
            self.parseOriginationDate = parseOriginationDate
            self.step = step
            self.rolloverAlias = rolloverAlias
            self.preferIlm = preferIlm
        }
    }
}

extension Elastic.Elasticsearch.IndicesIndexSettingsLifecycle.PreferIlm {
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

extension Elastic.Elasticsearch.IndicesIndexSettingsLifecycle {
    public enum PreferIlm: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case text(String)
        case other(JSON)
    }
}
