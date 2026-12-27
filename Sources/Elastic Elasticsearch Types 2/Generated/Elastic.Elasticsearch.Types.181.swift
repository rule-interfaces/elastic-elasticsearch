import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslPinnedDoc: Hashable, Sendable, JSON.Coded {
        @Named("_id")
        public var id: String
        @Named("_index")
        public var index: String?

        public init(id: String, index: String? = nil) {
            self.id = id
            self.index = index
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RankEvalDocumentRating: Hashable, Sendable, JSON.Coded {
        @Named("_id")
        public var id: String
        @Named("_index")
        public var index: String
        public var rating: Int64

        public init(id: String, index: String, rating: Int64) {
            self.id = id
            self.index = index
            self.rating = rating
        }
    }
}
