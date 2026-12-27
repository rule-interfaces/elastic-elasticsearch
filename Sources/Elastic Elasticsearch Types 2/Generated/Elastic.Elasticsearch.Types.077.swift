public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SqlColumn: Hashable, Sendable, JSON.Coded {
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
    public struct StreamsStatusStreamStatus: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SynonymsSynonymRuleRead: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var synonyms: String

        public init(id: String, synonyms: String) {
            self.id = id
            self.synonyms = synonyms
        }
    }
}
