require 'test_helper'
require 'minitest/mock'
require 'active_support/core_ext/object/blank' # the gem relies on the host app for present?/blank?

class RestApiTest < Minitest::Test
  def setup
    CommonApp.reset
    CommonApp.configure { |config| config.rest_api = 'https://commonapp.test' }
  end

  def test_timeouts_are_raised_as_themselves
    [RestClient::Exceptions::ReadTimeout, RestClient::Exceptions::OpenTimeout].each do |timeout|
      assert_raises(timeout) { call_raising(timeout.new) }
    end
  end

  def test_http_error_with_an_empty_body_is_raised_as_itself
    assert_raises(RestClient::BadGateway) { call_raising(http_error(RestClient::BadGateway, 502, '')) }
  end

  def test_http_error_with_a_non_json_body_is_raised_as_itself
    error = http_error(RestClient::BadGateway, 502, '<html>Bad Gateway</html>')

    assert_raises(RestClient::BadGateway) { call_raising(error) }
  end

  def test_http_error_with_a_json_body_is_returned
    error = http_error(RestClient::BadRequest, 400, '{"message":"Bad"}')

    assert_equal({ error_code: 400, response: { 'message' => 'Bad' } }, call_raising(error))
  end

  def test_internal_server_error_raises_server_error
    error = http_error(RestClient::InternalServerError, 500, '')

    assert_raises(CommonApp::ServerError) { call_raising(error) }
  end

  private

  def call_raising(error)
    RestClient::Request.stub(:execute, ->(*) { raise error }) do
      CommonApp::RestApi.new('post', 'forms/submit', {}, false).call
    end
  end

  def http_error(klass, code, body)
    response = String.new(body)
    response.define_singleton_method(:code) { code }
    klass.new(response)
  end
end
