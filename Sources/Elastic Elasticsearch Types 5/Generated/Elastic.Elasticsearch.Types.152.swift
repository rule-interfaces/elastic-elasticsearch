public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesAliasDefinition: Hashable, Sendable, JSON.Coded {
        public var filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var indexRouting: String?
        public var isWriteIndex: Bool?
        public var routing: String?
        public var searchRouting: String?
        public var isHidden: Bool?

        public init(
            filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            indexRouting: String? = nil,
            isWriteIndex: Bool? = nil,
            routing: String? = nil,
            searchRouting: String? = nil,
            isHidden: Bool? = nil
        ) {
            self.filter = filter
            self.indexRouting = indexRouting
            self.isWriteIndex = isWriteIndex
            self.routing = routing
            self.searchRouting = searchRouting
            self.isHidden = isHidden
        }
    }
}
