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

extension ElasticElasticsearchContracts5.Ml {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Calendars: Calendars.Interface, Sendable {
        public protocol Interface {
            var events: ElasticElasticsearchContracts5.Ml.Calendars.Events { get }
            var jobs: ElasticElasticsearchContracts5.Ml.Calendars.Jobs { get }
            func get(
                calendarId: String,
                _ query: ElasticElasticsearchContracts5.Ml.Calendars.Request.GetCalendarIdQuery,
                _ request: ElasticElasticsearchContracts5.Ml.Calendars.Request.GetCalendarId
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Calendars.Reply.GetCalendarId
            func post(
                calendarId: String,
                _ query: ElasticElasticsearchContracts5.Ml.Calendars.Request.PostQuery,
                _ request: ElasticElasticsearchContracts5.Ml.Calendars.Request.Post
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Calendars.Reply.Post
            func replace(
                calendarId: String,
                _ request: ElasticElasticsearchContracts5.Ml.Calendars.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Calendars.Reply.Replace
            func delete(calendarId: String) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func get(
                _ query: ElasticElasticsearchContracts5.Ml.Calendars.Request.GetQuery2,
                _ request: ElasticElasticsearchContracts5.Ml.Calendars.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Calendars.Reply.GetQuery
            func create(
                _ query: ElasticElasticsearchContracts5.Ml.Calendars.Request.CreateQuery,
                _ request: ElasticElasticsearchContracts5.Ml.Calendars.Request.Create
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Calendars.Reply.Create
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Calendars: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.Calendars.GetCalendarId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/calendars"
        \.calendarId
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.Calendars.Request.GetCalendarIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.Calendars.Request.GetCalendarId.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.Calendars.Post: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/calendars"
        \.calendarId
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.Calendars.Request.PostQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.Calendars.Request.Post.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.Calendars.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_ml/calendars"
        \.calendarId
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.Calendars.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.Calendars.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_ml/calendars"
        \.calendarId
    }
}

extension ElasticElasticsearchContracts5.Ml.Calendars.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/calendars"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.Calendars.Request.GetQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.Calendars.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.Calendars.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/calendars"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.Calendars.Request.CreateQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.Calendars.Request.Create.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.Calendars {
    public enum Request {}
}

extension ElasticElasticsearchContracts5.Ml.Calendars.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetCalendarIdQuery: Hashable, Sendable, Form.Coded {
        public var from: Int64?
        public var size: Int64?

        public init(from: Int64? = nil, size: Int64? = nil) {
            self.from = from
            self.size = size
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Calendars.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCalendarId: Hashable, Sendable, JSON.Coded {
        public var page: Elastic.Elasticsearch.MlPage?

        public init(page: Elastic.Elasticsearch.MlPage? = nil) {
            self.page = page
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Calendars.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PostQuery: Hashable, Sendable, Form.Coded {
        public var from: Int64?
        public var size: Int64?

        public init(from: Int64? = nil, size: Int64? = nil) {
            self.from = from
            self.size = size
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Calendars.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Post: Hashable, Sendable, JSON.Coded {
        public var page: Elastic.Elasticsearch.MlPage?

        public init(page: Elastic.Elasticsearch.MlPage? = nil) {
            self.page = page
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Calendars.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var jobIds: [String]?
        public var description: String?

        public init(jobIds: [String]? = nil, description: String? = nil) {
            self.jobIds = jobIds
            self.description = description
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Calendars.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery2: Hashable, Sendable, Form.Coded {
        public var from: Int64?
        public var size: Int64?

        public init(from: Int64? = nil, size: Int64? = nil) {
            self.from = from
            self.size = size
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Calendars.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var page: Elastic.Elasticsearch.MlPage?

        public init(page: Elastic.Elasticsearch.MlPage? = nil) {
            self.page = page
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Calendars.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var from: Int64?
        public var size: Int64?

        public init(from: Int64? = nil, size: Int64? = nil) {
            self.from = from
            self.size = size
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Calendars.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var page: Elastic.Elasticsearch.MlPage?

        public init(page: Elastic.Elasticsearch.MlPage? = nil) {
            self.page = page
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Calendars {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Ml.Calendars.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCalendarId: Hashable, Sendable, JSON.Coded {
        public var calendars: [Elastic.Elasticsearch.MlGetCalendarsCalendar]
        public var count: Int64

        public init(calendars: [Elastic.Elasticsearch.MlGetCalendarsCalendar], count: Int64) {
            self.calendars = calendars
            self.count = count
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Calendars.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Post: Hashable, Sendable, JSON.Coded {
        public var calendars: [Elastic.Elasticsearch.MlGetCalendarsCalendar]
        public var count: Int64

        public init(calendars: [Elastic.Elasticsearch.MlGetCalendarsCalendar], count: Int64) {
            self.calendars = calendars
            self.count = count
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Calendars.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var calendarId: String
        public var jobIds: Elastic.Elasticsearch.Ids
        public var description: String?

        public init(calendarId: String, jobIds: Elastic.Elasticsearch.Ids, description: String? = nil) {
            self.calendarId = calendarId
            self.jobIds = jobIds
            self.description = description
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Calendars.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var calendars: [Elastic.Elasticsearch.MlGetCalendarsCalendar]
        public var count: Int64

        public init(calendars: [Elastic.Elasticsearch.MlGetCalendarsCalendar], count: Int64) {
            self.calendars = calendars
            self.count = count
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Calendars.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var calendars: [Elastic.Elasticsearch.MlGetCalendarsCalendar]
        public var count: Int64

        public init(calendars: [Elastic.Elasticsearch.MlGetCalendarsCalendar], count: Int64) {
            self.calendars = calendars
            self.count = count
        }
    }
}
