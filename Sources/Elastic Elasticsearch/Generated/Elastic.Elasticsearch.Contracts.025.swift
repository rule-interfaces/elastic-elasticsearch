public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1 {
    public struct QueryExemplars: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1 {
    public var queryExemplars: Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.QueryExemplars { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.QueryExemplars {
    public func get(
        query: String,
        start: String,
        end: String,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryExemplars.Reply.GetIndex {
        try await self.contract.prometheus.api.v1.queryExemplars.get(
            index: self.index,
            ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryExemplars.RequestValues.GetIndexQuery(query: query, start: start, end: end, timeout: timeout)
        )
    }

    public func callAsFunction(
        query: String,
        start: String,
        end: String,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryExemplars.Reply.CallAsFunctionIndex {
        try await self.contract.prometheus.api.v1.queryExemplars(
            index: self.index,
            ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryExemplars.RequestValues.CallAsFunctionIndexQuery(query: query, start: start, end: end, timeout: timeout)
        )
    }
}
