public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Xpack {
    public struct Usage: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Xpack {
    public var usage: Elastic.Elasticsearch.Path.Xpack.Usage { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Xpack.Usage {
    public func get(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Xpack.Usage.Reply.Get {
        try await self.contract.xpack.usage.get(ElasticElasticsearchContracts8.Xpack.Usage.Request.GetQuery(masterTimeout: masterTimeout))
    }
}
