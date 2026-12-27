public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct HealthReport: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var healthReport: Elastic.Elasticsearch.Path.HealthReport { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.HealthReport {
    public func get(timeout: String? = nil, verbose: Bool? = nil, size: Int64? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.HealthReport.Reply.GetQuery {
        try await self.contract.healthReport.get(ElasticElasticsearchContracts2.HealthReport.Request.GetQuery(timeout: timeout, verbose: verbose, size: size))
    }
}
