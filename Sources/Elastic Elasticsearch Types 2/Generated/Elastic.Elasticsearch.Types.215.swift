public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageRuntimeFieldsType: Hashable, Sendable, JSON.Coded {
        public var charsMax: Int64
        public var charsTotal: Int64
        public var count: Int64
        public var docMax: Int64
        public var docTotal: Int64
        public var indexCount: Int64
        public var lang: [String]
        public var linesMax: Int64
        public var linesTotal: Int64
        public var name: String
        public var scriptlessCount: Int64
        public var shadowedCount: Int64
        public var sourceMax: Int64
        public var sourceTotal: Int64

        public init(
            charsMax: Int64,
            charsTotal: Int64,
            count: Int64,
            docMax: Int64,
            docTotal: Int64,
            indexCount: Int64,
            lang: [String],
            linesMax: Int64,
            linesTotal: Int64,
            name: String,
            scriptlessCount: Int64,
            shadowedCount: Int64,
            sourceMax: Int64,
            sourceTotal: Int64
        ) {
            self.charsMax = charsMax
            self.charsTotal = charsTotal
            self.count = count
            self.docMax = docMax
            self.docTotal = docTotal
            self.indexCount = indexCount
            self.lang = lang
            self.linesMax = linesMax
            self.linesTotal = linesTotal
            self.name = name
            self.scriptlessCount = scriptlessCount
            self.shadowedCount = shadowedCount
            self.sourceMax = sourceMax
            self.sourceTotal = sourceTotal
        }
    }
}
