// Connect the paired device with this exact name, or disconnect it when connected.
ObjC.import('IOBluetooth');
const norm = s => s.replace(/\u2019/g, "'").trim().toLowerCase();
function run(argv) {
  const list = $.IOBluetoothDevice.pairedDevices;
  const n = list.isNil() ? 0 : Number(list.count);
  if (argv[0] === '--list') {
    const r = [];
    for (let i = 0; i < n; i++) { const d = list.objectAtIndex(i); r.push(ObjC.unwrap(d.name) + ' | ' + d.isConnected); }
    return r.join('\n');
  }
  for (let i = 0; i < n; i++) {
    const d = list.objectAtIndex(i), name = ObjC.unwrap(d.name) || '';
    if (norm(name) !== norm(argv[0])) continue;
    const was = Boolean(d.isConnected), rc = Number(was ? d.closeConnection : d.openConnection);
    if (rc !== 0) throw new Error('Could not ' + (was ? 'disconnect ' : 'connect ') + name);
    return (was ? 'Disconnected ' : 'Connected ') + name;
  }
  throw new Error('Not paired: ' + argv[0]);
}
