import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkUpdate: Hashable, Sendable, JSON.Coded {
        public var detectNoop: Bool?
        public var doc: JSON?
        public var docAsUpsert: Bool?
        public var script: Elastic.Elasticsearch.Script?
        public var scriptedUpsert: Bool?
        public var ifSeqNo: Int64?
        public var ifPrimaryTerm: Int64?
        @Named("_source")
        public var source: Elastic.Elasticsearch.SearchSourceConfig?
        public var upsert: JSON?

        public init(
            detectNoop: Bool? = nil,
            doc: JSON? = nil,
            docAsUpsert: Bool? = nil,
            script: Elastic.Elasticsearch.Script? = nil,
            scriptedUpsert: Bool? = nil,
            ifSeqNo: Int64? = nil,
            ifPrimaryTerm: Int64? = nil,
            source: Elastic.Elasticsearch.SearchSourceConfig? = nil,
            upsert: JSON? = nil
        ) {
            self.detectNoop = detectNoop
            self.doc = doc
            self.docAsUpsert = docAsUpsert
            self.script = script
            self.scriptedUpsert = scriptedUpsert
            self.ifSeqNo = ifSeqNo
            self.ifPrimaryTerm = ifPrimaryTerm
            self.source = source
            self.upsert = upsert
        }
    }
}
