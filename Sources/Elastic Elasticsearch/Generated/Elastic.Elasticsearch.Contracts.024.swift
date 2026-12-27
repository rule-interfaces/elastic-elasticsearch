public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1 {
    public struct Query: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1 {
    public var query: Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.Query { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.Query {
    public func get(
        query: String,
        time: String? = nil,
        limit: Int64? = nil,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.Reply.GetIndex {
        try await self.contract.prometheus.api.v1.query.get(
            index: self.index,
            ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.RequestValues.GetIndexQuery(query: query, time: time, limit: limit, timeout: timeout)
        )
    }

    public func callAsFunction(
        query: String,
        time: String? = nil,
        limit: Int64? = nil,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.Reply.CallAsFunctionIndex {
        try await self.contract.prometheus.api.v1.query(
            index: self.index,
            ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.RequestValues.CallAsFunctionIndexQuery(query: query, time: time, limit: limit, timeout: timeout)
        )
    }
}
