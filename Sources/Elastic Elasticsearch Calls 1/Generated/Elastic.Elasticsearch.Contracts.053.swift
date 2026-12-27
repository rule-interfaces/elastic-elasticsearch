public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Cat {
    public struct Repository: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let repository: String
    }
}

extension Elastic.Elasticsearch.Path.Cat {
    public func repository(_ repository: String) -> Elastic.Elasticsearch.Path.Cat.Repository { .init(contract: contract, repository: repository) }
}

extension Elastic.Elasticsearch.Path.Cat.Repository {
    public func list(
        ignoreUnavailable: Bool? = nil,
        h: Elastic.Elasticsearch.CatTypesCatSnapshotsColumnsForm? = nil,
        s: Elastic.Elasticsearch.NamesForm? = nil,
        masterTimeout: String? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.Snapshots.Request.ListRepositoryQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Snapshots.Request.ListRepositoryQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatSnapshotsSnapshotsRecord] {
        try await self.contract.cat.snapshots.list(
            repository: self.repository,
            ElasticElasticsearchContracts1.Cat.Snapshots.Request.ListRepositoryQuery(
                ignoreUnavailable: ignoreUnavailable,
                h: h,
                s: s,
                masterTimeout: masterTimeout,
                format: format,
                help: help,
                v: v,
                bytes: bytes,
                time: time
            )
        )
    }
}
