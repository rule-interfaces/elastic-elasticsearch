public import Byte
public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types
public import JSON

extension Elastic.Elasticsearch.Path.Prometheus.Dataset.Api.V1 {
    public struct Write: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let dataset: String
    }
}

extension Elastic.Elasticsearch.Path.Prometheus.Dataset.Api.V1 {
    public var write: Elastic.Elasticsearch.Path.Prometheus.Dataset.Api.V1.Write { .init(contract: contract, dataset: dataset) }
}

extension Elastic.Elasticsearch.Path.Prometheus.Dataset.Api.V1.Write {
    public func callAsFunction(_ request: [Byte]) async throws(Elastic.Elasticsearch.Failure) -> JSON { try await self.contract.prometheus.metrics.api.v1.write(dataset: self.dataset, request) }
}
