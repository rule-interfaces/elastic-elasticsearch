public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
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
    public struct ResumeFollow: ResumeFollow.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                index: String,
                _ query: ElasticElasticsearchContracts1.Ccr.ResumeFollow.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts1.Ccr.ResumeFollow.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
        }
    }
}

extension ElasticElasticsearchContracts1.Ccr.ResumeFollow: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Ccr.ResumeFollow.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_create_from/{}/{}", "_inference/{}/{}", "_scripts/{}/{}", "_snapshot/{}/{}")
        \.index
        "_ccr/resume_follow"
        HTTP.Query.form(ElasticElasticsearchContracts1.Ccr.ResumeFollow.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts1.Ccr.ResumeFollow.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts1.Ccr.ResumeFollow {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts1.Ccr.ResumeFollow.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?

        public init(masterTimeout: String? = nil) {
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts1.Ccr.ResumeFollow.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var maxOutstandingReadRequests: Int64?
        public var maxOutstandingWriteRequests: Int64?
        public var maxReadRequestOperationCount: Int64?
        public var maxReadRequestSize: String?
        public var maxRetryDelay: Elastic.Elasticsearch.Duration?
        public var maxWriteBufferCount: Int64?
        public var maxWriteBufferSize: String?
        public var maxWriteRequestOperationCount: Int64?
        public var maxWriteRequestSize: String?
        public var readPollTimeout: Elastic.Elasticsearch.Duration?

        public init(
            maxOutstandingReadRequests: Int64? = nil,
            maxOutstandingWriteRequests: Int64? = nil,
            maxReadRequestOperationCount: Int64? = nil,
            maxReadRequestSize: String? = nil,
            maxRetryDelay: Elastic.Elasticsearch.Duration? = nil,
            maxWriteBufferCount: Int64? = nil,
            maxWriteBufferSize: String? = nil,
            maxWriteRequestOperationCount: Int64? = nil,
            maxWriteRequestSize: String? = nil,
            readPollTimeout: Elastic.Elasticsearch.Duration? = nil
        ) {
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
        }
    }
}
