public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Ml {
    public struct Calendar: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let calendarId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml {
    public func calendar(_ calendarId: String) -> Elastic.Elasticsearch.Path.Ml.Calendar { .init(contract: contract, calendarId: calendarId) }
}

extension Elastic.Elasticsearch.Path.Ml.Calendar {
    public func get(
        from: Int64? = nil,
        size: Int64? = nil,
        page: Elastic.Elasticsearch.MlPage? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Calendars.Reply.GetCalendarId {
        try await self.contract.ml.calendars.get(
            calendarId: self.calendarId,
            ElasticElasticsearchContracts5.Ml.Calendars.Request.GetCalendarIdQuery(from: from, size: size),
            ElasticElasticsearchContracts5.Ml.Calendars.Request.GetCalendarId(page: page)
        )
    }

    public func post(
        from: Int64? = nil,
        size: Int64? = nil,
        page: Elastic.Elasticsearch.MlPage? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Calendars.Reply.Post {
        try await self.contract.ml.calendars.post(
            calendarId: self.calendarId,
            ElasticElasticsearchContracts5.Ml.Calendars.Request.PostQuery(from: from, size: size),
            ElasticElasticsearchContracts5.Ml.Calendars.Request.Post(page: page)
        )
    }

    public func replace(jobIds: [String]? = nil, description: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Calendars.Reply.Replace {
        try await self.contract.ml.calendars.replace(calendarId: self.calendarId, ElasticElasticsearchContracts5.Ml.Calendars.Request.Replace(jobIds: jobIds, description: description))
    }

    public func delete() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase { try await self.contract.ml.calendars.delete(calendarId: self.calendarId) }
}
