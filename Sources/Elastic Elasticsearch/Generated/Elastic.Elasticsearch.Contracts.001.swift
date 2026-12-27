public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Prometheus.Api.V1 {
    public struct Query: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Prometheus.Api.V1 {
    public var query: Elastic.Elasticsearch.Path.Prometheus.Api.V1.Query { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Prometheus.Api.V1.Query {
    public func get(
        query: String,
        time: String? = nil,
        limit: Int64? = nil,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.Reply.GetQuery {
        try await self.contract.prometheus.api.v1.query.get(ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.RequestValues.GetQuery(query: query, time: time, limit: limit, timeout: timeout))
    }

    public func callAsFunction(
        query: String,
        time: String? = nil,
        limit: Int64? = nil,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.Reply.CallAsFunctionQuery {
        try await self.contract.prometheus.api.v1.query(
            ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.RequestValues.CallAsFunctionQuery(query: query, time: time, limit: limit, timeout: timeout)
        )
    }
}
