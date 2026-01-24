module Admin
  class BaseController < ApplicationController
    include AdminAuthorizable
    layout "admin"
  end
end
