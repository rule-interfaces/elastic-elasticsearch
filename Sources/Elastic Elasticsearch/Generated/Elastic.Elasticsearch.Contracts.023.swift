public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1 {
    public struct Metadata: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1 {
    public var metadata: Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.Metadata { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.Metadata {
    public func get(
        metric: String? = nil,
        limit: Int64? = nil,
        limitPerMetric: Int64? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.Metadata.Reply.GetIndex {
        try await self.contract.prometheus.api.v1.metadata.get(
            index: self.index,
            ElasticElasticsearchContracts6.Prometheus.Api.V1.Metadata.Request.GetIndexQuery(metric: metric, limit: limit, limitPerMetric: limitPerMetric)
        )
    }
}
