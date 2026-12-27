public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Target: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let target: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func target(_ target: String) -> Elastic.Elasticsearch.Path.Target { .init(contract: contract, target: target) }
}

extension Elastic.Elasticsearch.Path.Target {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Info.Reply.Get { try await self.contract.info.get(target: self.target) }
}
