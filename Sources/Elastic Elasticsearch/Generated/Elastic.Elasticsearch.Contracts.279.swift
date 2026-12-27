public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Item.Ilm {
    public struct Remove: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Ilm {
    public var remove: Elastic.Elasticsearch.Path.Item.Ilm.Remove { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Ilm.Remove {
    public func callAsFunction() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Ilm.Remove.Reply.CallAsFunction {
        try await self.contract.ilm.remove(index: self.index)
    }
}
