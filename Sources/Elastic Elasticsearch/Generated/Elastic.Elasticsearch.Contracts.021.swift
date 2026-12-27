public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.Label.Item {
    public struct Values: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.Label.Item {
    public var values: Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.Label.Item.Values { .init(contract: contract, index: index, name: name) }
}

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.Label.Item.Values {
    public func get(
        match: [String]? = nil,
        start: String? = nil,
        end: String? = nil,
        limit: Int64? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.Label.Values.Reply.GetIndex {
        try await self.contract.prometheus.api.v1.label.values.get(
            index: self.index,
            name: self.name,
            ElasticElasticsearchContracts6.Prometheus.Api.V1.Label.Values.Request.GetIndexQuery(match: match, start: start, end: end, limit: limit)
        )
    }
}
