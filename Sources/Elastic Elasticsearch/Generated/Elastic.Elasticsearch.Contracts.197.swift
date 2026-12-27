public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.ConnectorStep {
    public struct Native: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let connectorId: String
    }
}

extension Elastic.Elasticsearch.Path.ConnectorStep {
    public var native: Elastic.Elasticsearch.Path.ConnectorStep.Native { .init(contract: contract, connectorId: connectorId) }
}

extension Elastic.Elasticsearch.Path.ConnectorStep.Native {
    public func replace(isNative: Bool) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.Native.Reply.Replace {
        try await self.contract.connector.native.replace(connectorId: self.connectorId, ElasticElasticsearchContracts2.Connector.Native.Request.Replace(isNative: isNative))
    }
}
