public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.License {
    public struct BasicStatus: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.License {
    public var basicStatus: Elastic.Elasticsearch.Path.License.BasicStatus { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.License.BasicStatus {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.License.BasicStatus.Reply.Get { try await self.contract.license.basicStatus.get() }
}
