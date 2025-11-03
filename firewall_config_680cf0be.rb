#
# Cookbook:: firewall
# Recipe:: default
#
# Copyright:: 2025, Your Name
#

# Configure firewall rules using the firewall cookbook
# This recipe sets up basic firewall rules for security

# Allow SSH connections
firewall_rule 'ssh' do
  port     22
  protocol :tcp
  direction :in
  action   :allow
end

# Allow HTTP connections
firewall_rule 'http' do
  port     80
  protocol :tcp
  direction :in
  action   :allow
end

# Allow HTTPS connections
firewall_rule 'https' do
  port     443
  protocol :tcp
  direction :in
  action   :allow
end

# Allow loopback connections (essential for local services)
firewall_rule 'loopback' do
  interface 'lo'
  action :allow
end

# Allow established connections
firewall_rule 'allow_established' do
  connection_state [:related, :established]
  action :allow
end

# Block all other incoming connections by default
firewall_rule 'block_incoming' do
  direction :in
  action :block
  position 1000
end

# Configure firewall service
firewall 'default' do
  action [:enable, :reload]
end