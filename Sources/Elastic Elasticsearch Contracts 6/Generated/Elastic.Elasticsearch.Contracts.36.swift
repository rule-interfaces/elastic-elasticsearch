public import Elastic_Elasticsearch_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts6.Application.Analytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Event: Event.Interface, Sendable {
        public protocol Interface {
            func update(
                collectionName: String,
                eventType: String,
                _ query: ElasticElasticsearchContracts6.Application.Analytics.Event.Request.UpdateQuery,
                _ request: JSON
            ) async throws(Elastic.Elasticsearch.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, ElasticElasticsearchContracts6.Application.Analytics.Event.Reply.UpdateReply>
        }
    }
}

extension ElasticElasticsearchContracts6.Application.Analytics.Event: HTTP.Interface {}

extension ElasticElasticsearchContracts6.Application.Analytics.Event.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_application/analytics"
        \.collectionName
        "event"
        \.eventType
        HTTP.Query.form(ElasticElasticsearchContracts6.Application.Analytics.Event.Request.UpdateQuery.self)
        HTTP.Body.json(JSON.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<ElasticElasticsearchContracts6.Application.Analytics.Event.Reply.UpdateReply>>, Elastic.Elasticsearch.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), ElasticElasticsearchContracts6.Application.Analytics.Event.Reply.UpdateReply.coder), or: Elastic.Elasticsearch.Failure.refusal)
    }
}

extension ElasticElasticsearchContracts6.Application.Analytics.Event {
    public enum Request {}
}

extension ElasticElasticsearchContracts6.Application.Analytics.Event.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var debug: Bool?

        public init(debug: Bool? = nil) {
            self.debug = debug
        }
    }
}

extension ElasticElasticsearchContracts6.Application.Analytics.Event {
    public enum Reply {}
}

extension ElasticElasticsearchContracts6.Application.Analytics.Event.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var accepted: Bool
        public var event: JSON?

        public init(accepted: Bool, event: JSON? = nil) {
            self.accepted = accepted
            self.event = event
        }
    }
}

extension ElasticElasticsearchContracts6.Application.Analytics.Event.Reply {
    public enum UpdateReply: Hashable, Sendable {
        case ok(ElasticElasticsearchContracts6.Application.Analytics.Event.Reply.Update)
        case accepted
    }
}

extension ElasticElasticsearchContracts6.Application.Analytics.Event.Reply.UpdateReply {
    static var coder: HTTP.Reply.Cases<ElasticElasticsearchContracts6.Application.Analytics.Event.Reply.UpdateReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(ElasticElasticsearchContracts6.Application.Analytics.Event.Reply.Update.coder).parse(&reply))
                case 202: .accepted
                default: throw .malformed
                }
            },
            writing: { (value: ElasticElasticsearchContracts6.Application.Analytics.Event.Reply.UpdateReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(ElasticElasticsearchContracts6.Application.Analytics.Event.Reply.Update.coder).serialize(value, into: &reply)
                case (.accepted, 202): break
                default: throw .unprintable
                }
            }
        )
    }
}
