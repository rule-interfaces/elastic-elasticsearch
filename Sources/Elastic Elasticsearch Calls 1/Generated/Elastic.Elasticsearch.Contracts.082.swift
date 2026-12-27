import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Remote {
    public struct Info: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Remote {
    public var info: Elastic.Elasticsearch.Path.Remote.Info { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Remote.Info {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.ClusterRemoteInfoClusterRemoteInfo] { try await self.contract.remote.info.get() }
}
