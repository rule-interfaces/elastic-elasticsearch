public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_6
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

extension ElasticElasticsearchContracts1.Ccr {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Follow: Follow.Interface, Sendable {
        public protocol Interface {
            func replace(
                index: String,
                _ query: ElasticElasticsearchContracts1.Ccr.Follow.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts1.Ccr.Follow.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Ccr.Follow.Reply.Replace
        }
    }
}

extension ElasticElasticsearchContracts1.Ccr.Follow: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Ccr.Follow.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_create_from/{}/{}", "_inference/{}/{}", "_scripts/{}/{}", "_snapshot/{}/{}", "_synonyms/{}/{}")
        \.index
        "_ccr/follow"
        HTTP.Query.form(ElasticElasticsearchContracts1.Ccr.Follow.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts1.Ccr.Follow.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts1.Ccr.Follow {
    public enum Request {}
}

extension ElasticElasticsearchContracts1.Ccr.Follow.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm?

        public init(masterTimeout: String? = nil, waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil) {
            self.masterTimeout = masterTimeout
            self.waitForActiveShards = waitForActiveShards
        }
    }
}

extension ElasticElasticsearchContracts1.Ccr.Follow.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var leaderIndex: String
        public var remoteCluster: String
        public var dataStreamName: String?
        public var maxOutstandingReadRequests: Int64?
        public var maxOutstandingWriteRequests: Int64?
        public var maxReadRequestOperationCount: Int64?
        public var maxReadRequestSize: Elastic.Elasticsearch.ByteSize?
        public var maxRetryDelay: Elastic.Elasticsearch.Duration?
        public var maxWriteBufferCount: Int64?
        public var maxWriteBufferSize: Elastic.Elasticsearch.ByteSize?
        public var maxWriteRequestOperationCount: Int64?
        public var maxWriteRequestSize: Elastic.Elasticsearch.ByteSize?
        public var readPollTimeout: Elastic.Elasticsearch.Duration?
        public var settings: Elastic.Elasticsearch.IndicesIndexSettings?

        @inline(never)
        public init(
            leaderIndex: String,
            remoteCluster: String,
            dataStreamName: String? = nil,
            maxOutstandingReadRequests: Int64? = nil,
            maxOutstandingWriteRequests: Int64? = nil,
            maxReadRequestOperationCount: Int64? = nil,
            maxReadRequestSize: Elastic.Elasticsearch.ByteSize? = nil,
            maxRetryDelay: Elastic.Elasticsearch.Duration? = nil,
            maxWriteBufferCount: Int64? = nil,
            maxWriteBufferSize: Elastic.Elasticsearch.ByteSize? = nil,
            maxWriteRequestOperationCount: Int64? = nil,
            maxWriteRequestSize: Elastic.Elasticsearch.ByteSize? = nil,
            readPollTimeout: Elastic.Elasticsearch.Duration? = nil,
            settings: Elastic.Elasticsearch.IndicesIndexSettings? = nil
        ) {
            self.leaderIndex = leaderIndex
            self.remoteCluster = remoteCluster
            self.dataStreamName = dataStreamName
            self.maxOutstandingReadRequests = maxOutstandingReadRequests
            self.maxOutstandingWriteRequests = maxOutstandingWriteRequests
            self.maxReadRequestOperationCount = maxReadRequestOperationCount
            self.maxReadRequestSize = maxReadRequestSize
            self.maxRetryDelay = maxRetryDelay
            self.maxWriteBufferCount = maxWriteBufferCount
            self.maxWriteBufferSize = maxWriteBufferSize
            self.maxWriteRequestOperationCount = maxWriteRequestOperationCount
            self.maxWriteRequestSize = maxWriteRequestSize
            self.readPollTimeout = readPollTimeout
            self.settings = settings
        }
    }
}

extension ElasticElasticsearchContracts1.Ccr.Follow {
    public enum Reply {}
}

extension ElasticElasticsearchContracts1.Ccr.Follow.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var followIndexCreated: Bool
        public var followIndexShardsAcked: Bool
        public var indexFollowingStarted: Bool

        public init(followIndexCreated: Bool, followIndexShardsAcked: Bool, indexFollowingStarted: Bool) {
            self.followIndexCreated = followIndexCreated
            self.followIndexShardsAcked = followIndexShardsAcked
            self.indexFollowingStarted = indexFollowingStarted
        }
    }
}
