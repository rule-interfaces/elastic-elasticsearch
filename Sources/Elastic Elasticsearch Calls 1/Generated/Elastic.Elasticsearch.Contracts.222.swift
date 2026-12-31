public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON

extension Elastic.Elasticsearch.Path.Ingest.IpLocation.Database {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Ingest.IpLocation.Database {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.Ingest.IpLocation.Database.Item { .init(contract: contract, id: id) }
}

extension Elastic.Elasticsearch.Path.Ingest.IpLocation.Database.Item {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.IpLocation.Database.Reply.GetId {
        try await self.contract.ingest.ipLocation.database.get(id: self.id)
    }

    public func replace(
        name: String,
        masterTimeout: String? = nil,
        timeout: String? = nil,
        maxmind: Elastic.Elasticsearch.IngestMaxmind? = nil,
        ipinfo: JSON? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ingest.ipLocation.database.replace(
            id: self.id,
            ElasticElasticsearchContracts4.Ingest.IpLocation.Database.Request.ReplaceQuery(masterTimeout: masterTimeout, timeout: timeout),
            ElasticElasticsearchContracts4.Ingest.IpLocation.Database.Request.Replace(name: name, maxmind: maxmind, ipinfo: ipinfo)
        )
    }

    public func delete(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ingest.ipLocation.database.delete(
            id: self.id,
            ElasticElasticsearchContracts4.Ingest.IpLocation.Database.Request.DeleteQuery(masterTimeout: masterTimeout, timeout: timeout)
        )
    }
}
