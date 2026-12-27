public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Snapshot {
    public struct Status: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Snapshot {
    public var status: Elastic.Elasticsearch.Path.Snapshot.Status { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Snapshot.Status {
    public func get(ignoreUnavailable: Bool? = nil, masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Snapshot.Status.Reply.GetQuery {
        try await self.contract.snapshot.status.get(ElasticElasticsearchContracts6.Snapshot.Status.Request.GetQuery(ignoreUnavailable: ignoreUnavailable, masterTimeout: masterTimeout))
    }
}
