public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Prometheus.Api.V1 {
    public struct QueryExemplars: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Prometheus.Api.V1 {
    public var queryExemplars: Elastic.Elasticsearch.Path.Prometheus.Api.V1.QueryExemplars { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Prometheus.Api.V1.QueryExemplars {
    public func get(
        query: String,
        start: String,
        end: String,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryExemplars.Reply.GetQuery {
        try await self.contract.prometheus.api.v1.queryExemplars.get(
            ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryExemplars.RequestValues.GetQuery(query: query, start: start, end: end, timeout: timeout)
        )
    }

    public func callAsFunction(
        query: String,
        start: String,
        end: String,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryExemplars.Reply.CallAsFunctionQuery {
        try await self.contract.prometheus.api.v1.queryExemplars(
            ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryExemplars.RequestValues.CallAsFunctionQuery(query: query, start: start, end: end, timeout: timeout)
        )
    }
}
