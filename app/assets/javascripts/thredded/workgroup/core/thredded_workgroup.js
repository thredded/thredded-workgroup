window.ThreddedWorkgroup = window.ThreddedWorkgroup || {};

// Headers for (non-GET) ajax requests: sends the Rails CSRF token, so that jquery_ujs / rails-ujs aren't needed.
window.ThreddedWorkgroup.csrfHeaders = function () {
  var tokenTag = document.querySelector('meta[name="csrf-token"]');
  return tokenTag ? { 'X-CSRF-Token': tokenTag.content } : {};
};
