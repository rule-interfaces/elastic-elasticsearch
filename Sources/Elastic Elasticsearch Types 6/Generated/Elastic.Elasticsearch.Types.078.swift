import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherQueryWatch: Hashable, Sendable, JSON.Coded {
        @Named("_id")
        public var id: String
        public var status: Elastic.Elasticsearch.WatcherWatchStatus?
        public var watch: Elastic.Elasticsearch.WatcherWatch?
        @Named("_primary_term")
        public var primaryTerm: Int64?
        @Named("_seq_no")
        public var seqNo: Int64?

        @inline(never)
        public init(id: String, status: Elastic.Elasticsearch.WatcherWatchStatus? = nil, watch: Elastic.Elasticsearch.WatcherWatch? = nil, primaryTerm: Int64? = nil, seqNo: Int64? = nil) {
            self.id = id
            self.status = status
            self.watch = watch
            self.primaryTerm = primaryTerm
            self.seqNo = seqNo
        }
    }
}
