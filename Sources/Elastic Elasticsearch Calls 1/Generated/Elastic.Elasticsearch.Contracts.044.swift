public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Cat {
    public struct Snapshots: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cat {
    public var snapshots: Elastic.Elasticsearch.Path.Cat.Snapshots { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Cat.Snapshots {
    public func list(
        ignoreUnavailable: Bool? = nil,
        h: Elastic.Elasticsearch.CatTypesCatSnapshotsColumnsForm? = nil,
        s: Elastic.Elasticsearch.NamesForm? = nil,
        masterTimeout: String? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.Snapshots.Request.ListQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Snapshots.Request.ListQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatSnapshotsSnapshotsRecord] {
        try await self.contract.cat.snapshots.list(
            ElasticElasticsearchContracts1.Cat.Snapshots.Request.ListQuery(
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
