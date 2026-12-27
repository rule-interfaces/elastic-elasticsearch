public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml.Calendar {
    public struct Job: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let calendarId: String
        package let jobId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.Calendar {
    public func job(_ jobId: String) -> Elastic.Elasticsearch.Path.Ml.Calendar.Job { .init(contract: contract, calendarId: calendarId, jobId: jobId) }
}

extension Elastic.Elasticsearch.Path.Ml.Calendar.Job {
    public func replace() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Calendars.Jobs.Reply.Replace {
        try await self.contract.ml.calendars.jobs.replace(calendarId: self.calendarId, jobId: self.jobId)
    }

    public func delete() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Calendars.Jobs.Reply.Delete {
        try await self.contract.ml.calendars.jobs.delete(calendarId: self.calendarId, jobId: self.jobId)
    }
}
