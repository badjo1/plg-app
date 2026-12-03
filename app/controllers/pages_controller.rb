class PagesController < ApplicationController
	allow_unauthenticated_access
	def home
	end

	def what_we_do
	end

	def how_we_work
	end

	def community
	end

	def projects
	end

	def about
	end

	def playing_the_future
	end

	def communities
	end

	def live
	end

	def events
	end

	def stories
	end

	def who_we_are
	end

	def vision
	end

	def privacy
	end

	def governance
	end

	def token
	end

	def circles
		render layout: "landing"
	end

	def explorer
		render layout: "landing"
	end

	def members
	end

	def cryptoartfriends
	end

	def calendar
		to_url = "https://lu.ma/playground.amsterdam"
		redirect_to to_url, allow_other_host: true 
	end

	def featured
		to_url = "https://lu.ma/euampoxr"
		redirect_to to_url, allow_other_host: true 
	end

	def cryptoartfriend
		to_url = "https://luma.com/dxonvsdf"
		redirect_to to_url, allow_other_host: true 
	end

	def become_a_crypto_art_friend
		to_url = "https://luma.com/dxonvsdf"
		redirect_to to_url, allow_other_host: true 
	end

	def current_exhibition
		to_url = "https://luma.com/dxonvsdf"
		redirect_to to_url, allow_other_host: true 
	end

end
