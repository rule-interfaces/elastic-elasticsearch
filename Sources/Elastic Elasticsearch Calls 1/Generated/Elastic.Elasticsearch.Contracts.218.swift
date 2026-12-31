public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Ingest.Geoip.Database {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Ingest.Geoip.Database {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.Ingest.Geoip.Database.Item { .init(contract: contract, id: id) }
}

extension Elastic.Elasticsearch.Path.Ingest.Geoip.Database.Item {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.Geoip.Database.Reply.GetId {
        try await self.contract.ingest.geoip.database.get(id: self.id)
    }

    public func replace(
        name: String,
        maxmind: Elastic.Elasticsearch.IngestMaxmind,
        masterTimeout: String? = nil,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ingest.geoip.database.replace(
            id: self.id,
            ElasticElasticsearchContracts4.Ingest.Geoip.Database.Request.ReplaceQuery(masterTimeout: masterTimeout, timeout: timeout),
            ElasticElasticsearchContracts4.Ingest.Geoip.Database.Request.Replace(name: name, maxmind: maxmind)
        )
    }

    public func delete(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ingest.geoip.database.delete(id: self.id, ElasticElasticsearchContracts4.Ingest.Geoip.Database.Request.DeleteQuery(masterTimeout: masterTimeout, timeout: timeout))
    }
}
