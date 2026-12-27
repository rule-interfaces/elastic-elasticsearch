public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ingest.IpLocation {
    public struct Database: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ingest.IpLocation {
    public var database: Elastic.Elasticsearch.Path.Ingest.IpLocation.Database { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ingest.IpLocation.Database {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.IpLocation.Database.Reply.Get { try await self.contract.ingest.ipLocation.database.get() }
}
