// Keep saved queries and read permalinks in the browser's local storage
(function() {
  $(document).on('sync', function(event, action, value) {
    if (!action || !value) {
      return console.error('Error: sync called with empty params');
    }

    var model = (action === 'read' || action === 'unread') ? 'permalink' : 'query';
    var key = model + ':' + value;

    switch (action) {
    case 'read':
    case 'save':
      store.set(key, '');
      break;
    case 'unread':
    case 'unsave':
      store.remove(key);
      break;
    }
  });
}).call(this);
