import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Segments: Segments.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ElasticElasticsearchContracts3.Segments.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Segments.Reply.GetQuery
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts3.Segments.Request.GetIndexQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Segments.Reply.GetIndex
        }
    }
}

extension ElasticElasticsearchContracts3.Segments: HTTP.Interface {}

extension ElasticElasticsearchContracts3.Segments.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_segments"
        HTTP.Query.form(ElasticElasticsearchContracts3.Segments.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Segments.GetIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "_alias/{}",
            "_async_search/{}",
            "_component_template/{}",
            "_connector/{}",
            "_data_stream/{}",
            "_health_report/{}",
            "_index_template/{}",
            "_inference/{}",
            "_info/{}",
            "_nodes/{}",
            "_query_rules/{}",
            "_reindex/{}",
            "_scripts/{}",
            "_settings/{}",
            "_snapshot/{}",
            "_stats/{}",
            "_synonyms/{}",
            "_tasks/{}",
            "_template/{}",
            "_transform/{}"
        )
        \.index
        "_segments"
        HTTP.Query.form(ElasticElasticsearchContracts3.Segments.Request.GetIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Segments {
    public enum Request {}
}

extension ElasticElasticsearchContracts3.Segments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var includeAutoCalibration: Bool?
        public var vectorFormats: Bool?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreUnavailable: Bool? = nil,
            includeAutoCalibration: Bool? = nil,
            vectorFormats: Bool? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.includeAutoCalibration = includeAutoCalibration
            self.vectorFormats = vectorFormats
        }
    }
}

extension ElasticElasticsearchContracts3.Segments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var includeAutoCalibration: Bool?
        public var vectorFormats: Bool?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreUnavailable: Bool? = nil,
            includeAutoCalibration: Bool? = nil,
            vectorFormats: Bool? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.includeAutoCalibration = includeAutoCalibration
            self.vectorFormats = vectorFormats
        }
    }
}

extension ElasticElasticsearchContracts3.Segments {
    public enum Reply {}
}

extension ElasticElasticsearchContracts3.Segments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var indices: [String: Elastic.Elasticsearch.IndicesSegmentsIndexSegment]
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics

        public init(indices: [String: Elastic.Elasticsearch.IndicesSegmentsIndexSegment], shards: Elastic.Elasticsearch.ShardStatistics) {
            self.indices = indices
            self.shards = shards
        }
    }
}

extension ElasticElasticsearchContracts3.Segments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var indices: [String: Elastic.Elasticsearch.IndicesSegmentsIndexSegment]
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics

        public init(indices: [String: Elastic.Elasticsearch.IndicesSegmentsIndexSegment], shards: Elastic.Elasticsearch.ShardStatistics) {
            self.indices = indices
            self.shards = shards
        }
    }
}
