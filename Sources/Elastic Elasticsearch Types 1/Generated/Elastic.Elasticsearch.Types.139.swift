public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EsqlEsqlColumnInfo: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String

        public init(name: String, type: String) {
            self.name = name
            self.type = type
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EsqlDatasetFieldMapping: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var renameFrom: String?
        public var format: String?

        public init(type: String, renameFrom: String? = nil, format: String? = nil) {
            self.type = type
            self.renameFrom = renameFrom
            self.format = format
        }
    }
}
