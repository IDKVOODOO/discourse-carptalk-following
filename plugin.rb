# frozen_string_literal: true

# name: discourse-carptalk-following
# about: Personalised topic feed from followed users
# version: 1.0.1
# authors: CarpTalk

after_initialize do
  add_filter_custom_filter("my-feed") do |scope, values, guardian|

    user = guardian.user

    if !Array(values).include?("yes") ||
       user.nil? ||
       !SiteSetting.discourse_follow_enabled ||
       !user.respond_to?(:following)

      next scope.none
    end

    followed_users = user.following.select("users.id")

    scope.where(user_id: followed_users)

  end
end
