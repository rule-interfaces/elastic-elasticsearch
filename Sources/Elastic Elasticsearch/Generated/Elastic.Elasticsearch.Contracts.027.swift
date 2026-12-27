public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1 {
    public struct Series: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1 {
    public var series: Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.Series { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.Series {
    public func get(
        match: [String],
        start: String? = nil,
        end: String? = nil,
        limit: Int64? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.Reply.GetIndex {
        try await self.contract.prometheus.api.v1.series.get(
            index: self.index,
            ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.RequestValues.GetIndexQuery(match: match, start: start, end: end, limit: limit)
        )
    }

    public func callAsFunction(
        match: [String],
        start: String? = nil,
        end: String? = nil,
        limit: Int64? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.Reply.CallAsFunctionIndex {
        try await self.contract.prometheus.api.v1.series(
            index: self.index,
            ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.RequestValues.CallAsFunctionIndexQuery(match: match, start: start, end: end, limit: limit)
        )
    }
}
