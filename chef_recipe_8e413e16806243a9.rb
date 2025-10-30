# Chef recipe to install a package
#
# This recipe installs the curl package using the package resource

package 'curl' do
  action :install
end

# Example of a more complex recipe with conditional logic
# package 'wget' do
#   action :install
#   not_if { ::File.exist?('/usr/bin/wget') }
# end