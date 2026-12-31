public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchFetchProfileBreakdown: Hashable, Sendable, JSON.Coded {
        public var loadSource: Int64?
        public var loadSourceCount: Int64?
        public var loadStoredFields: Int64?
        public var loadStoredFieldsCount: Int64?
        public var nextReader: Int64?
        public var nextReaderCount: Int64?
        public var processCount: Int64?
        public var process: Int64?

        public init(
            loadSource: Int64? = nil,
            loadSourceCount: Int64? = nil,
            loadStoredFields: Int64? = nil,
            loadStoredFieldsCount: Int64? = nil,
            nextReader: Int64? = nil,
            nextReaderCount: Int64? = nil,
            processCount: Int64? = nil,
            process: Int64? = nil
        ) {
            self.loadSource = loadSource
            self.loadSourceCount = loadSourceCount
            self.loadStoredFields = loadStoredFields
            self.loadStoredFieldsCount = loadStoredFieldsCount
            self.nextReader = nextReader
            self.nextReaderCount = nextReaderCount
            self.processCount = processCount
            self.process = process
        }
    }
}
