public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1 {
    public struct Labels: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1 {
    public var labels: Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.Labels { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.Labels {
    public func get(
        match: [String]? = nil,
        start: String? = nil,
        end: String? = nil,
        limit: Int64? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.Labels.Reply.GetIndex {
        try await self.contract.prometheus.api.v1.labels.get(
            index: self.index,
            ElasticElasticsearchContracts6.Prometheus.Api.V1.Labels.RequestValues.GetIndexQuery(match: match, start: start, end: end, limit: limit)
        )
    }

    public func callAsFunction(
        match: [String]? = nil,
        start: String? = nil,
        end: String? = nil,
        limit: Int64? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.Labels.Reply.CallAsFunctionIndex {
        try await self.contract.prometheus.api.v1.labels(
            index: self.index,
            ElasticElasticsearchContracts6.Prometheus.Api.V1.Labels.RequestValues.CallAsFunctionIndexQuery(match: match, start: start, end: end, limit: limit)
        )
    }
}
