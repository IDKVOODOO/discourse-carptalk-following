# frozen_string_literal: true

# name: discourse-carptalk-following
# about: Personalised topic feed from followed users
# version: 1.0.0
# authors: CarpTalk

after_initialize do

  add_filter_custom_filter("following") do |scope, value, guardian|

    user = guardian.user

    if value != "me" ||
       user.nil? ||
       !SiteSetting.discourse_follow_enabled ||
       !user.respond_to?(:following)

      next scope.none
    end

    followed_users = user.following.select("users.id")

    scope.where(user_id: followed_users)

  end

end
