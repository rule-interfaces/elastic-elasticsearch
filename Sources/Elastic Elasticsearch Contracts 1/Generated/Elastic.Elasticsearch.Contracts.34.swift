public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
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

extension ElasticElasticsearchContracts1.Ccr {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AutoFollow: AutoFollow.Interface, Sendable {
        public protocol Interface {
            func get(
                name: String,
                _ query: ElasticElasticsearchContracts1.Ccr.AutoFollow.Request.GetNameQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Ccr.AutoFollow.Reply.GetName
            func replace(
                name: String,
                _ query: ElasticElasticsearchContracts1.Ccr.AutoFollow.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts1.Ccr.AutoFollow.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func delete(
                name: String,
                _ query: ElasticElasticsearchContracts1.Ccr.AutoFollow.Request.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func get(
                _ query: ElasticElasticsearchContracts1.Ccr.AutoFollow.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Ccr.AutoFollow.Reply.GetQuery
            func pause(
                name: String,
                _ query: ElasticElasticsearchContracts1.Ccr.AutoFollow.Request.PauseQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func resume(
                name: String,
                _ query: ElasticElasticsearchContracts1.Ccr.AutoFollow.Request.ResumeQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
        }
    }
}

extension ElasticElasticsearchContracts1.Ccr.AutoFollow: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Ccr.AutoFollow.GetName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ccr/auto_follow"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts1.Ccr.AutoFollow.Request.GetNameQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Ccr.AutoFollow.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_ccr/auto_follow"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts1.Ccr.AutoFollow.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts1.Ccr.AutoFollow.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts1.Ccr.AutoFollow.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_ccr/auto_follow"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts1.Ccr.AutoFollow.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Ccr.AutoFollow.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ccr/auto_follow"
        HTTP.Query.form(ElasticElasticsearchContracts1.Ccr.AutoFollow.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Ccr.AutoFollow.Pause: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ccr/auto_follow"
        \.name
        "pause"
        HTTP.Query.form(ElasticElasticsearchContracts1.Ccr.AutoFollow.Request.PauseQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Ccr.AutoFollow.Resume: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ccr/auto_follow"
        \.name
        "resume"
        HTTP.Query.form(ElasticElasticsearchContracts1.Ccr.AutoFollow.Request.ResumeQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Ccr.AutoFollow {
    public enum Request {}
}

extension ElasticElasticsearchContracts1.Ccr.AutoFollow.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNameQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?

        public init(masterTimeout: String? = nil) {
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts1.Ccr.AutoFollow.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?

        public init(masterTimeout: String? = nil) {
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts1.Ccr.AutoFollow.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var remoteCluster: String
        public var followIndexPattern: String?
        public var leaderIndexPatterns: [String]?
        public var leaderIndexExclusionPatterns: [String]?
        public var maxOutstandingReadRequests: Int64?
        public var settings: [String: JSON]?
        public var maxOutstandingWriteRequests: Int64?
        public var readPollTimeout: Elastic.Elasticsearch.Duration?
        public var maxReadRequestOperationCount: Int64?
        public var maxReadRequestSize: Elastic.Elasticsearch.ByteSize?
        public var maxRetryDelay: Elastic.Elasticsearch.Duration?
        public var maxWriteBufferCount: Int64?
        public var maxWriteBufferSize: Elastic.Elasticsearch.ByteSize?
        public var maxWriteRequestOperationCount: Int64?
        public var maxWriteRequestSize: Elastic.Elasticsearch.ByteSize?

        public init(
            remoteCluster: String,
            followIndexPattern: String? = nil,
            leaderIndexPatterns: [String]? = nil,
            leaderIndexExclusionPatterns: [String]? = nil,
            maxOutstandingReadRequests: Int64? = nil,
            settings: [String: JSON]? = nil,
            maxOutstandingWriteRequests: Int64? = nil,
            readPollTimeout: Elastic.Elasticsearch.Duration? = nil,
            maxReadRequestOperationCount: Int64? = nil,
            maxReadRequestSize: Elastic.Elasticsearch.ByteSize? = nil,
            maxRetryDelay: Elastic.Elasticsearch.Duration? = nil,
            maxWriteBufferCount: Int64? = nil,
            maxWriteBufferSize: Elastic.Elasticsearch.ByteSize? = nil,
            maxWriteRequestOperationCount: Int64? = nil,
            maxWriteRequestSize: Elastic.Elasticsearch.ByteSize? = nil
        ) {
            self.remoteCluster = remoteCluster
            self.followIndexPattern = followIndexPattern
            self.leaderIndexPatterns = leaderIndexPatterns
            self.leaderIndexExclusionPatterns = leaderIndexExclusionPatterns
            self.maxOutstandingReadRequests = maxOutstandingReadRequests
            self.settings = settings
            self.maxOutstandingWriteRequests = maxOutstandingWriteRequests
            self.readPollTimeout = readPollTimeout
            self.maxReadRequestOperationCount = maxReadRequestOperationCount
            self.maxReadRequestSize = maxReadRequestSize
            self.maxRetryDelay = maxRetryDelay
            self.maxWriteBufferCount = maxWriteBufferCount
            self.maxWriteBufferSize = maxWriteBufferSize
            self.maxWriteRequestOperationCount = maxWriteRequestOperationCount
            self.maxWriteRequestSize = maxWriteRequestSize
        }
    }
}

extension ElasticElasticsearchContracts1.Ccr.AutoFollow.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?

        public init(masterTimeout: String? = nil) {
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts1.Ccr.AutoFollow.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?

        public init(masterTimeout: String? = nil) {
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts1.Ccr.AutoFollow.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PauseQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?

        public init(masterTimeout: String? = nil) {
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts1.Ccr.AutoFollow.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ResumeQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?

        public init(masterTimeout: String? = nil) {
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts1.Ccr.AutoFollow {
    public enum Reply {}
}

extension ElasticElasticsearchContracts1.Ccr.AutoFollow.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetName: Hashable, Sendable, JSON.Coded {
        public var patterns: [Elastic.Elasticsearch.CcrGetAutoFollowPatternAutoFollowPattern]

        public init(patterns: [Elastic.Elasticsearch.CcrGetAutoFollowPatternAutoFollowPattern]) {
            self.patterns = patterns
        }
    }
}

extension ElasticElasticsearchContracts1.Ccr.AutoFollow.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var patterns: [Elastic.Elasticsearch.CcrGetAutoFollowPatternAutoFollowPattern]

        public init(patterns: [Elastic.Elasticsearch.CcrGetAutoFollowPatternAutoFollowPattern]) {
            self.patterns = patterns
        }
    }
}
