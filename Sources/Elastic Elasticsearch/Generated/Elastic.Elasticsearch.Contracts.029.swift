public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.Status {
    public struct Buildinfo: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.Status {
    public var buildinfo: Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.Status.Buildinfo { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.Status.Buildinfo {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.Status.Buildinfo.Reply.GetIndex {
        try await self.contract.prometheus.api.v1.status.buildinfo.get(index: self.index)
    }
}
