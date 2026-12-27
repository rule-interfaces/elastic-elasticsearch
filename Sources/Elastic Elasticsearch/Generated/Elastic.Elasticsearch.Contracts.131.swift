public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Slm {
    public struct Status: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Slm {
    public var status: Elastic.Elasticsearch.Path.Slm.Status { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Slm.Status {
    public func get(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Slm.Status.Reply.Get {
        try await self.contract.slm.status.get(ElasticElasticsearchContracts7.Slm.Status.Request.GetQuery(masterTimeout: masterTimeout, timeout: timeout))
    }
}
