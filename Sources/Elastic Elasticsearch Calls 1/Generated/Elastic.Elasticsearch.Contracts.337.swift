public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Prometheus.Api.V1 {
    public struct Metadata: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Prometheus.Api.V1 {
    public var metadata: Elastic.Elasticsearch.Path.Prometheus.Api.V1.Metadata { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Prometheus.Api.V1.Metadata {
    public func get(
        metric: String? = nil,
        limit: Int64? = nil,
        limitPerMetric: Int64? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.Metadata.Reply.GetQuery {
        try await self.contract.prometheus.api.v1.metadata.get(ElasticElasticsearchContracts6.Prometheus.Api.V1.Metadata.Request.GetQuery(metric: metric, limit: limit, limitPerMetric: limitPerMetric))
    }
}
