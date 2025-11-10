#!/usr/bin/env ruby
# frozen_string_literal: true

require 'dotenv'
Dotenv.load('.env.local')

welcome_message = ENV.fetch 'WELCOME_MESSAGE'

puts welcome_message
