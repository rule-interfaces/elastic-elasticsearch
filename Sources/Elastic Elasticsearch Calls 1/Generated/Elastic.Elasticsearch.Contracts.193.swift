public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Inference: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var inference: Elastic.Elasticsearch.Path.Inference { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Inference {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Inference.Reply.Get { try await self.contract.inference.get() }
}
