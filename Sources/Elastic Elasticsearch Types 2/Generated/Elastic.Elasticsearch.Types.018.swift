import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatSegmentsSegmentsRecord: Hashable, Sendable, JSON.Coded {
        public var index: String?
        public var shard: String?
        public var prirep: String?
        public var ip: String?
        public var id: String?
        public var segment: String?
        public var generation: String?
        @Named("docs.count")
        public var docsCount: String?
        @Named("docs.deleted")
        public var docsDeleted: String?
        public var size: Elastic.Elasticsearch.ByteSize?
        @Named("size.memory")
        public var sizeMemory: Elastic.Elasticsearch.ByteSize?
        public var committed: String?
        public var searchable: String?
        public var version: String?
        public var compound: String?

        public init(
            index: String? = nil,
            shard: String? = nil,
            prirep: String? = nil,
            ip: String? = nil,
            id: String? = nil,
            segment: String? = nil,
            generation: String? = nil,
            docsCount: String? = nil,
            docsDeleted: String? = nil,
            size: Elastic.Elasticsearch.ByteSize? = nil,
            sizeMemory: Elastic.Elasticsearch.ByteSize? = nil,
            committed: String? = nil,
            searchable: String? = nil,
            version: String? = nil,
            compound: String? = nil
        ) {
            self.index = index
            self.shard = shard
            self.prirep = prirep
            self.ip = ip
            self.id = id
            self.segment = segment
            self.generation = generation
            self.docsCount = docsCount
            self.docsDeleted = docsDeleted
            self.size = size
            self.sizeMemory = sizeMemory
            self.committed = committed
            self.searchable = searchable
            self.version = version
            self.compound = compound
        }
    }
}
