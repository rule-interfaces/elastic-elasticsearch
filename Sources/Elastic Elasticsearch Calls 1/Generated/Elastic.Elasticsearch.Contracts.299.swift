public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml.Calendar {
    public struct Jobs: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let calendarId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.Calendar {
    public var jobs: Elastic.Elasticsearch.Path.Ml.Calendar.Jobs { .init(contract: contract, calendarId: calendarId) }
}
