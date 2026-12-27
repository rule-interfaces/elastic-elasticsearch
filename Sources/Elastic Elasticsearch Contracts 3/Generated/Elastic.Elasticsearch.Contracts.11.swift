import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts3.DataStream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts3.DataStream.Stats.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.DataStream.Stats.Reply.GetQuery
            func get(
                name: String,
                _ query: ElasticElasticsearchContracts3.DataStream.Stats.Request.GetNameQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.DataStream.Stats.Reply.GetName
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Stats: HTTP.Interface {}

extension ElasticElasticsearchContracts3.DataStream.Stats.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_data_stream/_stats"
        HTTP.Query.form(ElasticElasticsearchContracts3.DataStream.Stats.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts3.DataStream.Stats.GetName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_data_stream"
        \.name
        "_stats"
        HTTP.Query.form(ElasticElasticsearchContracts3.DataStream.Stats.Request.GetNameQuery.self)
    }
}

extension ElasticElasticsearchContracts3.DataStream.Stats {
    public enum Request {}
}

extension ElasticElasticsearchContracts3.DataStream.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?

        public init(expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil) {
            self.expandWildcards = expandWildcards
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNameQuery: Hashable, Sendable, Form.Coded {
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?

        public init(expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil) {
            self.expandWildcards = expandWildcards
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Stats {
    public enum Reply {}
}

extension ElasticElasticsearchContracts3.DataStream.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics
        public var backingIndices: Int64
        public var dataStreamCount: Int64
        public var dataStreams: [Elastic.Elasticsearch.IndicesDataStreamsStatsDataStreamsStatsItem]
        public var totalStoreSizeBytes: Int64
        public var totalStoreSizes: Elastic.Elasticsearch.ByteSize?

        public init(
            shards: Elastic.Elasticsearch.ShardStatistics,
            backingIndices: Int64,
            dataStreamCount: Int64,
            dataStreams: [Elastic.Elasticsearch.IndicesDataStreamsStatsDataStreamsStatsItem],
            totalStoreSizeBytes: Int64,
            totalStoreSizes: Elastic.Elasticsearch.ByteSize? = nil
        ) {
            self.shards = shards
            self.backingIndices = backingIndices
            self.dataStreamCount = dataStreamCount
            self.dataStreams = dataStreams
            self.totalStoreSizeBytes = totalStoreSizeBytes
            self.totalStoreSizes = totalStoreSizes
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetName: Hashable, Sendable, JSON.Coded {
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics
        public var backingIndices: Int64
        public var dataStreamCount: Int64
        public var dataStreams: [Elastic.Elasticsearch.IndicesDataStreamsStatsDataStreamsStatsItem]
        public var totalStoreSizeBytes: Int64
        public var totalStoreSizes: Elastic.Elasticsearch.ByteSize?

        public init(
            shards: Elastic.Elasticsearch.ShardStatistics,
            backingIndices: Int64,
            dataStreamCount: Int64,
            dataStreams: [Elastic.Elasticsearch.IndicesDataStreamsStatsDataStreamsStatsItem],
            totalStoreSizeBytes: Int64,
            totalStoreSizes: Elastic.Elasticsearch.ByteSize? = nil
        ) {
            self.shards = shards
            self.backingIndices = backingIndices
            self.dataStreamCount = dataStreamCount
            self.dataStreams = dataStreams
            self.totalStoreSizeBytes = totalStoreSizeBytes
            self.totalStoreSizes = totalStoreSizes
        }
    }
}
