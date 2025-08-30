import si from "systeminformation";

interface StorageData {
  storageUsed: number;
  storageTotal: number;
  readLatency: number;
  writeLatency: number;
  readErrors: number;
  writeErrors: number;
  totalErrors: number;
  securityAlerts: number;
}

interface HardwareData {
  cpu: number;
  memory: number;
  diskSys: number;
  diskMedia: number;
  ping: number;
  packetLoss: number;
}

export async function getSystemData() {
  const storageData: StorageData = {
    storageUsed: 0,
    storageTotal: 0,
    readLatency: 0,
    writeLatency: 0,
    readErrors: 0,
    writeErrors: 0,
    totalErrors: 0,
    securityAlerts: 0,
  };

  const hardwareData: HardwareData = {
    cpu: 0,
    memory: 0,
    diskSys: 0,
    diskMedia: 0,
    ping: 0,
    packetLoss: 0,
  };

  // Get disk usage
  const fsSize = await si.fsSize();
  storageData.storageUsed = parseFloat(
    (
      fsSize.reduce((acc: any, disk: { used: any; }) => acc + disk.used, 0) /
      (1024 * 1024 * 1024)
    ).toFixed(0)
  );
  storageData.storageTotal = parseFloat(
    (
      fsSize.reduce((acc: any, disk: { size: any; }) => acc + disk.size, 0) /
      (1024 * 1024 * 1024)
    ).toFixed(0)
  );

  hardwareData.diskSys = parseFloat(
    ((storageData.storageUsed / storageData.storageTotal) * 100).toFixed(2)
  );
  hardwareData.diskMedia = parseFloat(
    ((storageData.storageUsed / storageData.storageTotal) * 100).toFixed(2)
  );

  // Get CPU usage
  const cpuInfo = await si.currentLoad();
  hardwareData.cpu = parseFloat(cpuInfo.currentLoad.toFixed(2));

  // Get memory usage
  const memInfo = await si.mem();
  hardwareData.memory = parseFloat(
    ((memInfo.used / memInfo.total) * 100).toFixed(2)
  );

  // Get disk IO stats
  const diskIO = await si.disksIO();
  if (diskIO) {
    storageData.readLatency = parseFloat((diskIO.rIO_sec || 0).toFixed(2));
    storageData.writeLatency = parseFloat((diskIO.wIO_sec || 0).toFixed(2));
    storageData.readErrors = parseFloat((diskIO.rIO || 0).toFixed(2));
    storageData.writeErrors = parseFloat((diskIO.wIO || 0).toFixed(2));
    storageData.totalErrors = parseFloat((diskIO.tIO || 0).toFixed(2));
  }

  return { storageData, hardwareData };
}
