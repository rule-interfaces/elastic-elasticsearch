public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import JSON

extension Elastic.Elasticsearch.Path.Item.Doc {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Doc {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.Item.Doc.Item { .init(contract: contract, index: index, id: id) }
}

extension Elastic.Elasticsearch.Path.Item.Doc.Item {
    public func get(
        preference: String? = nil,
        realtime: Bool? = nil,
        refresh: Bool? = nil,
        routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
        source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm? = nil,
        sourceExcludes: Elastic.Elasticsearch.FieldsForm? = nil,
        sourceExcludeVectors: Bool? = nil,
        sourceIncludes: Elastic.Elasticsearch.FieldsForm? = nil,
        storedFields: Elastic.Elasticsearch.FieldsForm? = nil,
        version: Int64? = nil,
        versionType: ElasticElasticsearchContracts2.Doc.Request.GetQuery.VersionType? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.GetGetResult {
        try await self.contract.doc.get(
            index: self.index,
            id: self.id,
            ElasticElasticsearchContracts2.Doc.Request.GetQuery(
                preference: preference,
                realtime: realtime,
                refresh: refresh,
                routing: routing,
                source: source,
                sourceExcludes: sourceExcludes,
                sourceExcludeVectors: sourceExcludeVectors,
                sourceIncludes: sourceIncludes,
                storedFields: storedFields,
                version: version,
                versionType: versionType
            )
        )
    }

    public func post(_ query: ElasticElasticsearchContracts2.Doc.Request.PostQuery, _ request: JSON) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.WriteResponseBase {
        try await self.contract.doc.post(index: self.index, id: self.id, query, request)
    }

    public func replace(_ query: ElasticElasticsearchContracts2.Doc.Request.ReplaceQuery, _ request: JSON) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.WriteResponseBase {
        try await self.contract.doc.replace(index: self.index, id: self.id, query, request)
    }

    public func delete(
        ifPrimaryTerm: Int64? = nil,
        ifSeqNo: Int64? = nil,
        refresh: ElasticElasticsearchContracts2.Doc.Request.DeleteQuery.Refresh? = nil,
        routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
        timeout: String? = nil,
        version: Int64? = nil,
        versionType: ElasticElasticsearchContracts2.Doc.Request.DeleteQuery.VersionType? = nil,
        waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.WriteResponseBase {
        try await self.contract.doc.delete(
            index: self.index,
            id: self.id,
            ElasticElasticsearchContracts2.Doc.Request.DeleteQuery(
                ifPrimaryTerm: ifPrimaryTerm,
                ifSeqNo: ifSeqNo,
                refresh: refresh,
                routing: routing,
                timeout: timeout,
                version: version,
                versionType: versionType,
                waitForActiveShards: waitForActiveShards
            )
        )
    }

    public func head(
        preference: String? = nil,
        realtime: Bool? = nil,
        refresh: Bool? = nil,
        routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
        source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm? = nil,
        sourceExcludes: Elastic.Elasticsearch.FieldsForm? = nil,
        sourceIncludes: Elastic.Elasticsearch.FieldsForm? = nil,
        storedFields: Elastic.Elasticsearch.FieldsForm? = nil,
        version: Int64? = nil,
        versionType: ElasticElasticsearchContracts2.Doc.Request.HeadQuery.VersionType? = nil
    ) async throws(Elastic.Elasticsearch.Failure) {
        try await self.contract.doc.head(
            index: self.index,
            id: self.id,
            ElasticElasticsearchContracts2.Doc.Request.HeadQuery(
                preference: preference,
                realtime: realtime,
                refresh: refresh,
                routing: routing,
                source: source,
                sourceExcludes: sourceExcludes,
                sourceIncludes: sourceIncludes,
                storedFields: storedFields,
                version: version,
                versionType: versionType
            )
        )
    }
}
