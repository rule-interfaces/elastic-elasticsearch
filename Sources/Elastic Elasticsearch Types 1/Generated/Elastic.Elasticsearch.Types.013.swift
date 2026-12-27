public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatComponentTemplatesComponentTemplate: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var version: Elastic.Elasticsearch.CatComponentTemplatesComponentTemplate.Version
        public var aliasCount: String
        public var mappingCount: String
        public var settingsCount: String
        public var metadataCount: String
        public var includedIn: String

        public init(
            name: String,
            version: Elastic.Elasticsearch.CatComponentTemplatesComponentTemplate.Version,
            aliasCount: String,
            mappingCount: String,
            settingsCount: String,
            metadataCount: String,
            includedIn: String
        ) {
            self.name = name
            self.version = version
            self.aliasCount = aliasCount
            self.mappingCount = mappingCount
            self.settingsCount = settingsCount
            self.metadataCount = metadataCount
            self.includedIn = includedIn
        }
    }
}

extension Elastic.Elasticsearch.CatComponentTemplatesComponentTemplate.Version {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.CatComponentTemplatesComponentTemplate {
    public enum Version: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}
