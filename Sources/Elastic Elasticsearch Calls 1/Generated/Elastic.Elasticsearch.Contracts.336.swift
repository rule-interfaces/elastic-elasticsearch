public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Prometheus.Api.V1 {
    public struct Labels: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Prometheus.Api.V1 {
    public var labels: Elastic.Elasticsearch.Path.Prometheus.Api.V1.Labels { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Prometheus.Api.V1.Labels {
    public func get(
        match: [String]? = nil,
        start: String? = nil,
        end: String? = nil,
        limit: Int64? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.Labels.Reply.GetQuery {
        try await self.contract.prometheus.api.v1.labels.get(ElasticElasticsearchContracts6.Prometheus.Api.V1.Labels.RequestValues.GetQuery(match: match, start: start, end: end, limit: limit))
    }

    public func callAsFunction(
        match: [String]? = nil,
        start: String? = nil,
        end: String? = nil,
        limit: Int64? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.Labels.Reply.CallAsFunctionQuery {
        try await self.contract.prometheus.api.v1.labels(ElasticElasticsearchContracts6.Prometheus.Api.V1.Labels.RequestValues.CallAsFunctionQuery(match: match, start: start, end: end, limit: limit))
    }
}
