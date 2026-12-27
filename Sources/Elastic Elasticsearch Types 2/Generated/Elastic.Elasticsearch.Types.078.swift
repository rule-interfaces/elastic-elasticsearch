public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SynonymsSynonymRule: Hashable, Sendable, JSON.Coded {
        public var synonyms: String
        public var id: String?

        public init(synonyms: String, id: String? = nil) {
            self.synonyms = synonyms
            self.id = id
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SynonymsGetSynonymsSetsSynonymsSetItem: Hashable, Sendable, JSON.Coded {
        public var synonymsSet: String
        public var count: Int64

        public init(synonymsSet: String, count: Int64) {
            self.synonymsSet = synonymsSet
            self.count = count
        }
    }
}
