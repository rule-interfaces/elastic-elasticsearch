public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
public import Elastic_Elasticsearch_Types_6
public import JSON

extension Elastic.Elasticsearch.Path.Ingest.Pipeline {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Ingest.Pipeline {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.Ingest.Pipeline.Item { .init(contract: contract, id: id) }
}

extension Elastic.Elasticsearch.Path.Ingest.Pipeline.Item {
    public func get(masterTimeout: String? = nil, summary: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IngestPipeline] {
        try await self.contract.ingest.pipeline.get(id: self.id, ElasticElasticsearchContracts4.Ingest.Pipeline.Request.GetIdQuery(masterTimeout: masterTimeout, summary: summary))
    }

    public func replace(
        masterTimeout: String? = nil,
        timeout: String? = nil,
        ifVersion: Int64? = nil,
        meta: [String: JSON]? = nil,
        description: String? = nil,
        onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]? = nil,
        processors: [Elastic.Elasticsearch.IngestProcessorContainer]? = nil,
        version: Int64? = nil,
        deprecated: Bool? = nil,
        fieldAccessPattern: ElasticElasticsearchContracts4.Ingest.Pipeline.Request.Replace.FieldAccessPattern? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ingest.pipeline.replace(
            id: self.id,
            ElasticElasticsearchContracts4.Ingest.Pipeline.Request.ReplaceQuery(masterTimeout: masterTimeout, timeout: timeout, ifVersion: ifVersion),
            ElasticElasticsearchContracts4.Ingest.Pipeline.Request.Replace(
                meta: meta,
                description: description,
                onFailure: onFailure,
                processors: processors,
                version: version,
                deprecated: deprecated,
                fieldAccessPattern: fieldAccessPattern
            )
        )
    }

    public func delete(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ingest.pipeline.delete(id: self.id, ElasticElasticsearchContracts4.Ingest.Pipeline.Request.DeleteQuery(masterTimeout: masterTimeout, timeout: timeout))
    }
}
