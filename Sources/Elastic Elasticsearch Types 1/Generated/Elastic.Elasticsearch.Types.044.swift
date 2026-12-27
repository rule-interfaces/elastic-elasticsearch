public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatTemplatesTemplatesRecord: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var indexPatterns: String?
        public var order: String?
        public var version: Elastic.Elasticsearch.CatTemplatesTemplatesRecord.Version?
        public var composedOf: String?

        public init(name: String? = nil, indexPatterns: String? = nil, order: String? = nil, version: Elastic.Elasticsearch.CatTemplatesTemplatesRecord.Version? = nil, composedOf: String? = nil) {
            self.name = name
            self.indexPatterns = indexPatterns
            self.order = order
            self.version = version
            self.composedOf = composedOf
        }
    }
}

extension Elastic.Elasticsearch.CatTemplatesTemplatesRecord.Version {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .typesVersionString(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .typesVersionString(let value): try String.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.CatTemplatesTemplatesRecord {
    public enum Version: Hashable, Sendable, JSON.Coded {
        indirect case typesVersionString(String)
        indirect case text(String)
        case other(JSON)
    }
}
