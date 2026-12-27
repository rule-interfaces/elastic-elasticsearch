import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Ml.Calendar {
    public struct Event: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let calendarId: String
        package let eventId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.Calendar {
    public func event(_ eventId: String) -> Elastic.Elasticsearch.Path.Ml.Calendar.Event { .init(contract: contract, calendarId: calendarId, eventId: eventId) }
}

extension Elastic.Elasticsearch.Path.Ml.Calendar.Event {
    public func delete() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ml.calendars.events.delete(calendarId: self.calendarId, eventId: self.eventId)
    }
}
