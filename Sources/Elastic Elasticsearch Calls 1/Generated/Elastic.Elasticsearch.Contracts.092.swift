public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Dangling: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var dangling: Elastic.Elasticsearch.Path.Dangling { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Dangling {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Dangling.Reply.Get { try await self.contract.dangling.get() }
}
