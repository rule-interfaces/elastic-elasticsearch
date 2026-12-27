import Coder_Macros
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatAliasesAliasesRecord: Hashable, Sendable, JSON.Coded {
        public var alias: String?
        public var index: String?
        public var filter: String?
        @Named("routing.index")
        public var routingIndex: String?
        @Named("routing.search")
        public var routingSearch: String?
        public var isWriteIndex: String?

        public init(alias: String? = nil, index: String? = nil, filter: String? = nil, routingIndex: String? = nil, routingSearch: String? = nil, isWriteIndex: String? = nil) {
            self.alias = alias
            self.index = index
            self.filter = filter
            self.routingIndex = routingIndex
            self.routingSearch = routingSearch
            self.isWriteIndex = isWriteIndex
        }
    }
}
