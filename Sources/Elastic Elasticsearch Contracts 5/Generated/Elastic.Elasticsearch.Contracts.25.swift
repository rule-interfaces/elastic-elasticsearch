public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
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

extension ElasticElasticsearchContracts5.Ml.Calendars {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func delete(calendarId: String, eventId: String) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func get(
                calendarId: String,
                _ query: ElasticElasticsearchContracts5.Ml.Calendars.Events.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Calendars.Events.Reply.Get
            func create(
                calendarId: String,
                _ request: ElasticElasticsearchContracts5.Ml.Calendars.Events.Request.Create
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Calendars.Events.Reply.Create
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Calendars.Events: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.Calendars.Events.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_ml/calendars"
        \.calendarId
        "events"
        \.eventId
    }
}

extension ElasticElasticsearchContracts5.Ml.Calendars.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/calendars"
        \.calendarId
        "events"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.Calendars.Events.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.Calendars.Events.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/calendars"
        \.calendarId
        "events"
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.Calendars.Events.Request.Create.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.Calendars.Events {
    public enum Request {}
}

extension ElasticElasticsearchContracts5.Ml.Calendars.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var end: Elastic.Elasticsearch.DateTimeForm?
        public var from: Int64?
        public var jobId: String?
        public var size: Int64?
        public var start: Elastic.Elasticsearch.DateTimeForm?

        public init(end: Elastic.Elasticsearch.DateTimeForm? = nil, from: Int64? = nil, jobId: String? = nil, size: Int64? = nil, start: Elastic.Elasticsearch.DateTimeForm? = nil) {
            self.end = end
            self.from = from
            self.jobId = jobId
            self.size = size
            self.start = start
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Calendars.Events.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var events: [Elastic.Elasticsearch.MlCalendarEvent]

        public init(events: [Elastic.Elasticsearch.MlCalendarEvent]) {
            self.events = events
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Calendars.Events {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Ml.Calendars.Events.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var events: [Elastic.Elasticsearch.MlCalendarEvent]

        public init(count: Int64, events: [Elastic.Elasticsearch.MlCalendarEvent]) {
            self.count = count
            self.events = events
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Calendars.Events.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var events: [Elastic.Elasticsearch.MlCalendarEvent]

        public init(events: [Elastic.Elasticsearch.MlCalendarEvent]) {
            self.events = events
        }
    }
}
