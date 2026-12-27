import Coder_Macros
public import Elastic_Elasticsearch_Types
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

extension ElasticElasticsearchContracts7.Streams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ElasticElasticsearchContracts7.Streams.Status.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Streams.Status.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts7.Streams.Status: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Streams.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_streams/status"
        HTTP.Query.form(ElasticElasticsearchContracts7.Streams.Status.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Streams.Status {
    public enum Request {}
}

extension ElasticElasticsearchContracts7.Streams.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?

        public init(masterTimeout: String? = nil) {
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts7.Streams.Status {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Streams.Status.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var logs: Elastic.Elasticsearch.StreamsStatusStreamStatus
        @Named("logs.otel")
        public var logsOtel: Elastic.Elasticsearch.StreamsStatusStreamStatus
        @Named("logs.ecs")
        public var logsEcs: Elastic.Elasticsearch.StreamsStatusStreamStatus

        public init(logs: Elastic.Elasticsearch.StreamsStatusStreamStatus, logsOtel: Elastic.Elasticsearch.StreamsStatusStreamStatus, logsEcs: Elastic.Elasticsearch.StreamsStatusStreamStatus) {
            self.logs = logs
            self.logsOtel = logsOtel
            self.logsEcs = logsEcs
        }
    }
}
