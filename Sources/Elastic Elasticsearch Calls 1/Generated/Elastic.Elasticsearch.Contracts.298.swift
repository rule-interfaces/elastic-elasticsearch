public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path.Ml.Calendar {
    public struct Events: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let calendarId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.Calendar {
    public var events: Elastic.Elasticsearch.Path.Ml.Calendar.Events { .init(contract: contract, calendarId: calendarId) }
}

extension Elastic.Elasticsearch.Path.Ml.Calendar.Events {
    public func get(
        end: Elastic.Elasticsearch.DateTimeForm? = nil,
        from: Int64? = nil,
        jobId: String? = nil,
        size: Int64? = nil,
        start: Elastic.Elasticsearch.DateTimeForm? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Calendars.Events.Reply.Get {
        try await self.contract.ml.calendars.events.get(
            calendarId: self.calendarId,
            ElasticElasticsearchContracts5.Ml.Calendars.Events.Request.GetQuery(end: end, from: from, jobId: jobId, size: size, start: start)
        )
    }

    public func create(events: [Elastic.Elasticsearch.MlCalendarEvent]) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Calendars.Events.Reply.Create {
        try await self.contract.ml.calendars.events.create(calendarId: self.calendarId, ElasticElasticsearchContracts5.Ml.Calendars.Events.Request.Create(events: events))
    }
}
