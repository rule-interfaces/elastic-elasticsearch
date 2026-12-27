public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Prometheus.Api.V1 {
    public struct QueryRange: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Prometheus.Api.V1 {
    public var queryRange: Elastic.Elasticsearch.Path.Prometheus.Api.V1.QueryRange { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Prometheus.Api.V1.QueryRange {
    public func get(
        query: String,
        start: String,
        end: String,
        step: String,
        limit: Int64? = nil,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryRange.Reply.GetQuery {
        try await self.contract.prometheus.api.v1.queryRange.get(
            ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryRange.RequestValues.GetQuery(query: query, start: start, end: end, step: step, limit: limit, timeout: timeout)
        )
    }

    public func callAsFunction(
        query: String,
        start: String,
        end: String,
        step: String,
        limit: Int64? = nil,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryRange.Reply.CallAsFunctionQuery {
        try await self.contract.prometheus.api.v1.queryRange(
            ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryRange.RequestValues.CallAsFunctionQuery(query: query, start: start, end: end, step: step, limit: limit, timeout: timeout)
        )
    }
}
