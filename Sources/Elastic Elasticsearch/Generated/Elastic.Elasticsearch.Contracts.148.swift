public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Streams {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.Streams {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.Streams.Item { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.Streams.Item {
    public func disable(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.streams.disable(name: self.name, ElasticElasticsearchContracts7.Streams.Request.DisableQuery(masterTimeout: masterTimeout, timeout: timeout))
    }

    public func enable(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.streams.enable(name: self.name, ElasticElasticsearchContracts7.Streams.Request.EnableQuery(masterTimeout: masterTimeout, timeout: timeout))
    }
}
