public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ingest.Geoip {
    public struct Database: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ingest.Geoip {
    public var database: Elastic.Elasticsearch.Path.Ingest.Geoip.Database { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ingest.Geoip.Database {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.Geoip.Database.Reply.Get { try await self.contract.ingest.geoip.database.get() }
}
