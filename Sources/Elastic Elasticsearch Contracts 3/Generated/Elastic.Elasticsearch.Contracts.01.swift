public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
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
    public struct Block: Block.Interface, Sendable {
        public protocol Interface {
            func replace(
                index: String,
                block: String,
                _ query: ElasticElasticsearchContracts3.Block.Request.ReplaceQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Block.Reply.Replace
            func delete(
                index: String,
                block: String,
                _ query: ElasticElasticsearchContracts3.Block.Request.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Block.Reply.Delete
        }
    }
}

extension ElasticElasticsearchContracts3.Block: HTTP.Interface {}

extension ElasticElasticsearchContracts3.Block.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except(
            "_connector/{}/_api_key_id",
            "_connector/{}/_check_in",
            "_connector/{}/_configuration",
            "_connector/{}/_error",
            "_connector/{}/_features",
            "_connector/{}/_filtering",
            "_connector/{}/_index_name",
            "_connector/{}/_name",
            "_connector/{}/_native",
            "_connector/{}/_pipeline",
            "_connector/{}/_scheduling",
            "_connector/{}/_service_type",
            "_connector/{}/_status",
            "_create_from/{}/{}",
            "_data_stream/{}/_lifecycle",
            "_data_stream/{}/_mappings",
            "_data_stream/{}/_options",
            "_data_stream/{}/_settings",
            "_inference/{}/_update",
            "_inference/{}/{}",
            "_scripts/{}/{}",
            "_snapshot/{}/{}",
            "_synonyms/{}/{}"
        )
        \.index
        "_block"
        \.block
        HTTP.Query.form(ElasticElasticsearchContracts3.Block.Request.ReplaceQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Block.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("_data_stream/{}/_lifecycle", "_data_stream/{}/_options", "_inference/{}/{}", "_snapshot/{}/{}", "_synonyms/{}/{}")
        \.index
        "_block"
        \.block
        HTTP.Query.form(ElasticElasticsearchContracts3.Block.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Block {
    public enum Request {}
}

extension ElasticElasticsearchContracts3.Block.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var masterTimeout: String?
        public var timeout: String?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreUnavailable: Bool? = nil,
            masterTimeout: String? = nil,
            timeout: String? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts3.Block.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var masterTimeout: String?
        public var timeout: String?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreUnavailable: Bool? = nil,
            masterTimeout: String? = nil,
            timeout: String? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts3.Block {
    public enum Reply {}
}

extension ElasticElasticsearchContracts3.Block.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var acknowledged: Bool
        public var shardsAcknowledged: Bool
        public var indices: [Elastic.Elasticsearch.IndicesAddBlockAddIndicesBlockStatus]

        public init(acknowledged: Bool, shardsAcknowledged: Bool, indices: [Elastic.Elasticsearch.IndicesAddBlockAddIndicesBlockStatus]) {
            self.acknowledged = acknowledged
            self.shardsAcknowledged = shardsAcknowledged
            self.indices = indices
        }
    }
}

extension ElasticElasticsearchContracts3.Block.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var acknowledged: Bool
        public var indices: [Elastic.Elasticsearch.IndicesRemoveBlockRemoveIndicesBlockStatus]

        public init(acknowledged: Bool, indices: [Elastic.Elasticsearch.IndicesRemoveBlockRemoveIndicesBlockStatus]) {
            self.acknowledged = acknowledged
            self.indices = indices
        }
    }
}
