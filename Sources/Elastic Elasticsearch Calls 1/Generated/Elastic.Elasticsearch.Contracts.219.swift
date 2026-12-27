public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ingest.Geoip {
    public struct Stats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ingest.Geoip {
    public var stats: Elastic.Elasticsearch.Path.Ingest.Geoip.Stats { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ingest.Geoip.Stats {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.Geoip.Stats.Reply.Get { try await self.contract.ingest.geoip.stats.get() }
}
