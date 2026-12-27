import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import JSON

extension Elastic.Elasticsearch.Path {
    public struct Cat: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var cat: Elastic.Elasticsearch.Path.Cat { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Cat {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> JSON { try await self.contract.cat.get() }
}
