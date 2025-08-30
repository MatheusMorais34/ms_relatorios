import express from "express";
import cors from "cors";

import { setupSwagger } from "./config/swagger";
import relatorioContatosRoute from "./routes/relatorioContatosRoute";
import relatorioAgentesRoute from "./routes/relatorioAgentesRoute";
import relatorioAPI from "./routes/relatorioAPI";
import dashboardApi from "./routes/dashboardApiExterna";
import sessionRoute from "./routes/sessionRoute";
import relatorioTicket from "./routes/relatorioTickets";
import relatorioTicketesContato from "./routes/relatorioTicketesContato";
import relatorioFechamento from "./routes/relatorioFechamentoRouter";
import relatorioJanelas from "./routes/relatorioJanelas";
import userRoutes from "./routes/userRoutes";
import dashboardRoutes from "./routes/dashboardSuper";
import systemRoutes from "./routes/systemRoutes";
import errorHandler from "./errors/errorHandler";

const app = express();

app.use(cors());
setupSwagger(app);

app.use(express.json());

app.use("/api", relatorioContatosRoute);
app.use("/api", relatorioAgentesRoute);
app.use("/api", dashboardApi);
app.use("/api", relatorioAPI);
app.use("/api", relatorioTicket);
app.use("/api", relatorioTicketesContato);
app.use("/api", sessionRoute);
app.use("/api", relatorioFechamento);
app.use("/api", relatorioJanelas);
app.use("/api", userRoutes);
app.use("/dash", dashboardRoutes);
app.use("/dash", systemRoutes);

app.use(
  async (
    err: Error,
    req: express.Request,
    res: express.Response,
    next: express.NextFunction
  ) => {
    errorHandler(err, req, res, next);
  }
);

export default app;
