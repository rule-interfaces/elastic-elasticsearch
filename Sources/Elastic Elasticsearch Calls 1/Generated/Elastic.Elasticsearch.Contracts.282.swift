public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml {
    public struct Info: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ml {
    public var info: Elastic.Elasticsearch.Path.Ml.Info { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ml.Info {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Info.Reply.Get { try await self.contract.ml.info.get() }
}
