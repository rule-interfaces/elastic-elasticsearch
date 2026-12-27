public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1 {
    public struct QueryRange: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1 {
    public var queryRange: Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.QueryRange { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.QueryRange {
    public func get(
        query: String,
        start: String,
        end: String,
        step: String,
        limit: Int64? = nil,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryRange.Reply.GetIndex {
        try await self.contract.prometheus.api.v1.queryRange.get(
            index: self.index,
            ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryRange.RequestValues.GetIndexQuery(query: query, start: start, end: end, step: step, limit: limit, timeout: timeout)
        )
    }

    public func callAsFunction(
        query: String,
        start: String,
        end: String,
        step: String,
        limit: Int64? = nil,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryRange.Reply.CallAsFunctionIndex {
        try await self.contract.prometheus.api.v1.queryRange(
            index: self.index,
            ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryRange.RequestValues.CallAsFunctionIndexQuery(query: query, start: start, end: end, step: step, limit: limit, timeout: timeout)
        )
    }
}
