
// -----------------------------------------------------
const String dbSquema ='''
CREATE TABLE IF NOT EXISTS lottery(
  id VARCHAR(40) PRIMARY KEY NOT NULL,
  name VARCHAR(50) NOT NULL,
  minRange INTEGER NOT NULL,
  maxRange INTEGER NOT NULL,
  winners TEXT NOT NULL,
  exceptions TEXT NOT NULL,
  allowDuplicateWinner INTEGER NOT NULL DEFAULT 0,
  winnerCount INTEGER NOT NULL,
  duration INTEGER NOT NULL,
  numCols INTEGER NOT NULL,
  soundEffect INTEGER NOT NULL,
  music INTEGER NOT NULL,
  withdrawal INTEGER NOT NULL,
  restartResult INTEGER NOT NULL
);
''';
// -----------------------------------------------------