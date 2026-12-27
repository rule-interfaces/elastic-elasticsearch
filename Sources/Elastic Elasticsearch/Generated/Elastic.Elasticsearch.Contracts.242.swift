public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Repository {
    public struct Status: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let repository: String
    }
}

extension Elastic.Elasticsearch.Path.Repository {
    public var status: Elastic.Elasticsearch.Path.Repository.Status { .init(contract: contract, repository: repository) }
}

extension Elastic.Elasticsearch.Path.Repository.Status {
    public func get(
        ignoreUnavailable: Bool? = nil,
        masterTimeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Snapshot.Status.Reply.GetRepositoryQuery {
        try await self.contract.snapshot.status.get(
            repository: self.repository,
            ElasticElasticsearchContracts6.Snapshot.Status.Request.GetRepositoryQuery(ignoreUnavailable: ignoreUnavailable, masterTimeout: masterTimeout)
        )
    }
}
