import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkUpdateOperation: Hashable, Sendable, JSON.Coded {
        @Named("_id")
        public var id: String?
        @Named("_index")
        public var index: String?
        public var routing: String?
        public var ifPrimaryTerm: Int64?
        public var ifSeqNo: Int64?
        public var requireAlias: Bool?
        public var retryOnConflict: Int64?
        public var pipeline: String?
        public var listExecutedPipelines: Bool?
        @Named("_source")
        public var source: Elastic.Elasticsearch.SearchSourceConfig?

        public init(
            id: String? = nil,
            index: String? = nil,
            routing: String? = nil,
            ifPrimaryTerm: Int64? = nil,
            ifSeqNo: Int64? = nil,
            requireAlias: Bool? = nil,
            retryOnConflict: Int64? = nil,
            pipeline: String? = nil,
            listExecutedPipelines: Bool? = nil,
            source: Elastic.Elasticsearch.SearchSourceConfig? = nil
        ) {
            self.id = id
            self.index = index
            self.routing = routing
            self.ifPrimaryTerm = ifPrimaryTerm
            self.ifSeqNo = ifSeqNo
            self.requireAlias = requireAlias
            self.retryOnConflict = retryOnConflict
            self.pipeline = pipeline
            self.listExecutedPipelines = listExecutedPipelines
            self.source = source
        }
    }
}
