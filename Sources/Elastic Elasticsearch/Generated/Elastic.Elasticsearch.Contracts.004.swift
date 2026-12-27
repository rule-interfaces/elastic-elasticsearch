public import Byte
public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types
public import JSON

extension Elastic.Elasticsearch.Path.Prometheus.Api.V1 {
    public struct Write: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Prometheus.Api.V1 {
    public var write: Elastic.Elasticsearch.Path.Prometheus.Api.V1.Write { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Prometheus.Api.V1.Write {
    public func callAsFunction(_ request: [Byte]) async throws(Elastic.Elasticsearch.Failure) -> JSON { try await self.contract.prometheus.api.v1.write(request) }
}
