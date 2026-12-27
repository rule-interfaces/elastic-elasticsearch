public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ilm {
    public struct Status: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ilm {
    public var status: Elastic.Elasticsearch.Path.Ilm.Status { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ilm.Status {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Ilm.Status.Reply.Get { try await self.contract.ilm.status.get() }
}
