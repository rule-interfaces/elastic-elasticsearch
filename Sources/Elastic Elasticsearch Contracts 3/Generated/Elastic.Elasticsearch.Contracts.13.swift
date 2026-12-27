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
    public struct Options: Options.Interface, Sendable {
        public protocol Interface {
            func get(
                name: String,
                _ query: ElasticElasticsearchContracts3.DataStream.Options.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.DataStream.Options.Reply.Get
            func replace(
                name: String,
                _ query: ElasticElasticsearchContracts3.DataStream.Options.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts3.DataStream.Options.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func delete(
                name: String,
                _ query: ElasticElasticsearchContracts3.DataStream.Options.Request.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Options: HTTP.Interface {}

extension ElasticElasticsearchContracts3.DataStream.Options.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_data_stream"
        \.name
        "_options"
        HTTP.Query.form(ElasticElasticsearchContracts3.DataStream.Options.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts3.DataStream.Options.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_data_stream"
        \.name
        "_options"
        HTTP.Query.form(ElasticElasticsearchContracts3.DataStream.Options.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.DataStream.Options.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts3.DataStream.Options.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_data_stream"
        \.name
        "_options"
        HTTP.Query.form(ElasticElasticsearchContracts3.DataStream.Options.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts3.DataStream.Options {
    public enum Request {}
}

extension ElasticElasticsearchContracts3.DataStream.Options.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var masterTimeout: String?

        public init(expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, masterTimeout: String? = nil) {
            self.expandWildcards = expandWildcards
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Options.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var masterTimeout: String?
        public var timeout: String?

        public init(expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, masterTimeout: String? = nil, timeout: String? = nil) {
            self.expandWildcards = expandWildcards
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Options.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var failureStore: Elastic.Elasticsearch.IndicesDataStreamFailureStore?

        public init(failureStore: Elastic.Elasticsearch.IndicesDataStreamFailureStore? = nil) {
            self.failureStore = failureStore
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Options.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var masterTimeout: String?
        public var timeout: String?

        public init(expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, masterTimeout: String? = nil, timeout: String? = nil) {
            self.expandWildcards = expandWildcards
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Options {
    public enum Reply {}
}

extension ElasticElasticsearchContracts3.DataStream.Options.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var dataStreams: [Elastic.Elasticsearch.IndicesGetDataStreamOptionsDataStreamWithOptions]

        public init(dataStreams: [Elastic.Elasticsearch.IndicesGetDataStreamOptionsDataStreamWithOptions]) {
            self.dataStreams = dataStreams
        }
    }
}
