import dotenv from 'dotenv';

dotenv.config();

export default {
  secret: process.env.JWT_SECRET || "DPHmNRZWZ4isLF9vXkMv1QabvpcA80Rc",
  expiresIn: "3d",
  refreshSecret: process.env.JWT_REFRESH_SECRET || "EMPehEbrAdi7s8fGSeYzqGQbV5wrjH4i",
  refreshExpiresIn: "7d",
};