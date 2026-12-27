public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Prometheus.Api.V1.Status {
    public struct Buildinfo: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Prometheus.Api.V1.Status {
    public var buildinfo: Elastic.Elasticsearch.Path.Prometheus.Api.V1.Status.Buildinfo { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Prometheus.Api.V1.Status.Buildinfo {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.Status.Buildinfo.Reply.Get {
        try await self.contract.prometheus.api.v1.status.buildinfo.get()
    }
}
