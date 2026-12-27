public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Streams {
    public struct Status: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Streams {
    public var status: Elastic.Elasticsearch.Path.Streams.Status { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Streams.Status {
    public func get(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Streams.Status.Reply.Get {
        try await self.contract.streams.status.get(ElasticElasticsearchContracts7.Streams.Status.Request.GetQuery(masterTimeout: masterTimeout))
    }
}
