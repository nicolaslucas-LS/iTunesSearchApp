enum APIState: Equatable{
    case idle
    case loading
    case loaded([Track])
    case error(String)
}
