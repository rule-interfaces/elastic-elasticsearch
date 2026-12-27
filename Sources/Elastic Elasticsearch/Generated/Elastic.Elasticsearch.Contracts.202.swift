public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path {
    public struct IndexUuid: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let indexUuid: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func indexUuid(_ indexUuid: String) -> Elastic.Elasticsearch.Path.IndexUuid { .init(contract: contract, indexUuid: indexUuid) }
}

extension Elastic.Elasticsearch.Path.IndexUuid {
    public func update(
        acceptDataLoss: Bool? = nil,
        masterTimeout: String? = nil,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.dangling.update(
            indexUuid: self.indexUuid,
            ElasticElasticsearchContracts2.Dangling.Request.UpdateQuery(acceptDataLoss: acceptDataLoss, masterTimeout: masterTimeout, timeout: timeout)
        )
    }

    public func delete(
        acceptDataLoss: Bool? = nil,
        masterTimeout: String? = nil,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.dangling.delete(
            indexUuid: self.indexUuid,
            ElasticElasticsearchContracts2.Dangling.Request.DeleteQuery(acceptDataLoss: acceptDataLoss, masterTimeout: masterTimeout, timeout: timeout)
        )
    }
}
