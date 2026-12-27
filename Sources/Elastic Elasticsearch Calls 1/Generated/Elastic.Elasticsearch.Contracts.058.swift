public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Ccr.AutoFollow {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.Ccr.AutoFollow {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.Ccr.AutoFollow.Item { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.Ccr.AutoFollow.Item {
    public func get(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Ccr.AutoFollow.Reply.GetName {
        try await self.contract.ccr.autoFollow.get(name: self.name, ElasticElasticsearchContracts1.Ccr.AutoFollow.Request.GetNameQuery(masterTimeout: masterTimeout))
    }

    public func replace(
        _ query: ElasticElasticsearchContracts1.Ccr.AutoFollow.Request.ReplaceQuery,
        _ request: ElasticElasticsearchContracts1.Ccr.AutoFollow.Request.Replace
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ccr.autoFollow.replace(name: self.name, query, request)
    }

    public func delete(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ccr.autoFollow.delete(name: self.name, ElasticElasticsearchContracts1.Ccr.AutoFollow.Request.DeleteQuery(masterTimeout: masterTimeout))
    }

    public func pause(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ccr.autoFollow.pause(name: self.name, ElasticElasticsearchContracts1.Ccr.AutoFollow.Request.PauseQuery(masterTimeout: masterTimeout))
    }

    public func resume(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ccr.autoFollow.resume(name: self.name, ElasticElasticsearchContracts1.Ccr.AutoFollow.Request.ResumeQuery(masterTimeout: masterTimeout))
    }
}
