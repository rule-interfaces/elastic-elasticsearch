public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Prometheus.Api.V1 {
    public struct Series: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Prometheus.Api.V1 {
    public var series: Elastic.Elasticsearch.Path.Prometheus.Api.V1.Series { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Prometheus.Api.V1.Series {
    public func get(
        match: [String],
        start: String? = nil,
        end: String? = nil,
        limit: Int64? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.Reply.GetQuery {
        try await self.contract.prometheus.api.v1.series.get(ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.RequestValues.GetQuery(match: match, start: start, end: end, limit: limit))
    }

    public func callAsFunction(
        match: [String],
        start: String? = nil,
        end: String? = nil,
        limit: Int64? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.Reply.CallAsFunctionQuery {
        try await self.contract.prometheus.api.v1.series(ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.RequestValues.CallAsFunctionQuery(match: match, start: start, end: end, limit: limit))
    }
}
