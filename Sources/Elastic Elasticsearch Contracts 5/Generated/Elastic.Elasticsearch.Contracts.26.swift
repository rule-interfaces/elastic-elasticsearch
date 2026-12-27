public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts5.Ml.Calendars {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            func replace(calendarId: String, jobId: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Calendars.Jobs.Reply.Replace
            func delete(calendarId: String, jobId: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Calendars.Jobs.Reply.Delete
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Calendars.Jobs: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.Calendars.Jobs.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_ml/calendars"
        \.calendarId
        "jobs"
        \.jobId
    }
}

extension ElasticElasticsearchContracts5.Ml.Calendars.Jobs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_ml/calendars"
        \.calendarId
        "jobs"
        \.jobId
    }
}

extension ElasticElasticsearchContracts5.Ml.Calendars.Jobs {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Ml.Calendars.Jobs.Reply {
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

extension ElasticElasticsearchContracts5.Ml.Calendars.Jobs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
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
