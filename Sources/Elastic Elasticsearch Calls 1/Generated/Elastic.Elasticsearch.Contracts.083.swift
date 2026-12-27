public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path {
    public struct Connector: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var connector: Elastic.Elasticsearch.Path.Connector { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Connector {
    public func list(
        from: Int64? = nil,
        size: Int64? = nil,
        indexName: Elastic.Elasticsearch.IndicesForm? = nil,
        connectorName: Elastic.Elasticsearch.NamesForm? = nil,
        serviceType: Elastic.Elasticsearch.NamesForm? = nil,
        includeDeleted: Bool? = nil,
        query: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.Reply.List {
        try await self.contract.connector.list(
            ElasticElasticsearchContracts2.Connector.Request.ListQuery(
                from: from,
                size: size,
                indexName: indexName,
                connectorName: connectorName,
                serviceType: serviceType,
                includeDeleted: includeDeleted,
                query: query
            )
        )
    }

    public func create(
        description: String? = nil,
        indexName: String? = nil,
        isNative: Bool? = nil,
        language: String? = nil,
        name: String? = nil,
        serviceType: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.Reply.Create {
        try await self.contract.connector.create(
            ElasticElasticsearchContracts2.Connector.Request.Create(description: description, indexName: indexName, isNative: isNative, language: language, name: name, serviceType: serviceType)
        )
    }

    public func replace(
        description: String? = nil,
        indexName: String? = nil,
        isNative: Bool? = nil,
        language: String? = nil,
        name: String? = nil,
        serviceType: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.Reply.ReplaceRequest {
        try await self.contract.connector.replace(
            ElasticElasticsearchContracts2.Connector.Request.ReplaceRequest(
                description: description,
                indexName: indexName,
                isNative: isNative,
                language: language,
                name: name,
                serviceType: serviceType
            )
        )
    }
}
