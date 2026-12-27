public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path {
    public struct Snapshot: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var snapshot: Elastic.Elasticsearch.Path.Snapshot { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Snapshot {
    public func get(local: Bool? = nil, masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.SnapshotRepository] {
        try await self.contract.snapshot.get(ElasticElasticsearchContracts6.Snapshot.Request.GetQuery(local: local, masterTimeout: masterTimeout))
    }
}
